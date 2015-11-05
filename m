From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/20] nixos: add keystone, nova, neutron, glance modules
Date: Thu, 05 Nov 2015 18:46:51 +0000
Message-ID: <10839.patch.aa5e462051d9@nixpkgs.nixlore.dev>
In-Reply-To: <10839@nixpkgs.nixlore.dev>
References: <10839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10839/commits/aa5e462051d923895144a6fe61a7d49cb630ecf8
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix             |   4 +
 nixos/modules/virtualisation/glance.nix   | 121 ++++++++
 nixos/modules/virtualisation/keystone.nix | 111 +++++++
 nixos/modules/virtualisation/neutron.nix  | 232 ++++++++++++++
 nixos/modules/virtualisation/nova.nix     | 360 ++++++++++++++--------
 nixos/tests/openstack.nix                 | 178 +++++++++++
 6 files changed, 880 insertions(+), 126 deletions(-)
 create mode 100644 nixos/modules/virtualisation/glance.nix
 create mode 100644 nixos/modules/virtualisation/keystone.nix
 create mode 100644 nixos/modules/virtualisation/neutron.nix
 create mode 100644 nixos/tests/openstack.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index a8cf38f1c8fe..b7dd689f0ea5 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -505,6 +505,10 @@
   ./virtualisation/lxd.nix
   ./virtualisation/amazon-options.nix
   ./virtualisation/openvswitch.nix
+  ./virtualisation/keystone.nix
+  ./virtualisation/glance.nix
+  ./virtualisation/neutron.nix
+  ./virtualisation/nova.nix
   ./virtualisation/parallels-guest.nix
   ./virtualisation/virtualbox-guest.nix
   ./virtualisation/virtualbox-host.nix
diff --git a/nixos/modules/virtualisation/glance.nix b/nixos/modules/virtualisation/glance.nix
new file mode 100644
index 000000000000..7eeb6855328c
--- /dev/null
+++ b/nixos/modules/virtualisation/glance.nix
@@ -0,0 +1,121 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.virtualisation.glance;
+  commonConf = ''
+    [database]
+    connection = mysql://glance:glance@localhost/glance
+    notification_driver = noop
+
+    [keystone_authtoken]
+    auth_uri = http://localhost:5000
+    auth_url = http://localhost:35357
+    auth_plugin = password
+    project_name = service
+    project_domain_id = default
+    user_domain_id = default
+    username = glance
+    password = asdasd
+
+    [glance_store]
+    default_store = file
+    filesystem_store_datadir = /var/lib/glance/images/
+  '';
+  glanceApiConf = pkgs.writeText "glance-api.conf" ''
+    ${commonConf}
+
+    [paste_deploy]
+    flavor = keystone
+    config_file = ${cfg.package}/etc/glance-api-paste.ini
+  '';
+  glanceRegistryConf = pkgs.writeText "glance-registry.conf" ''
+    ${commonConf}
+
+    [paste_deploy]
+    config_file = ${cfg.package}/etc/glance-registry-paste.ini
+  '';
+in {
+
+  options.virtualisation.glance = {
+    package = mkOption {
+      type = types.package;
+      example = literalExample "pkgs.glance";
+      description = ''
+        Glance package to use.
+      '';
+    };
+
+    # TODO: s/Nova/Glance/
+    enableSingleNode = mkOption {
+      default = false;
+      type = types.bool;
+      description = ''
+        This option enables Nova, also known as OpenStack Compute,
+        a cloud computing system, as a single-machine
+        installation.  That is, all of Nova's components are
+        enabled on this machine, using SQLite as Nova's database.
+        This is useful for evaluating and experimenting with Nova.
+        However, for a real cloud computing environment, you'll
+        want to enable some of Nova's services on other machines,
+        and use a database such as MySQL.
+      '';
+    };
+  };
+
+
+  config = mkIf cfg.enableSingleNode {
+    # Note: when changing the default, make it conditional on
+    # ‘system.stateVersion’ to maintain compatibility with existing
+    # systems!
+    virtualisation.glance.package = mkDefault pkgs.glance;
+
+    users.extraUsers = [{
+      name = "glance";
+      group = "glance";
+    }];
+    users.extraGroups = [{
+      name = "glance";
+    }];
+
+    systemd.services.glance-registry = {
+      description = "OpenStack Glance Registry Daemon";
+      after = [ "mysql.service" "network.target"];
+      path = [ cfg.package pkgs.mysql ];
+      wantedBy = [ "multi-user.target" ];
+      preStart = ''
+        mkdir -m 775 -p /var/lib/glance/{images,scrubber,image_cache}
+        chown glance:glance /var/lib/glance/{images,scrubber,image_cache}
+
+        # TODO: move out of here
+        mysql -u root -N -e "create database glance;" || true
+        mysql -u root -N -e "GRANT ALL PRIVILEGES ON glance.* TO 'glance'@'localhost' IDENTIFIED BY 'glance';"
+        mysql -u root -N -e "GRANT ALL PRIVILEGES ON glance.* TO 'glance'@'%' IDENTIFIED BY 'glance';"
+
+        # Initialise the database
+        ${cfg.package}/bin/glance-manage --config-file=${glanceApiConf} --config-file=${glanceRegistryConf} db_sync
+      '';
+      serviceConfig = {
+        PermissionsStartOnly = true; # preStart must be run as root
+        TimeoutStartSec = "600"; # 10min for initial db migrations
+        User = "glance";
+        Group = "glance";
+        ExecStart = "${cfg.package}/bin/glance-registry --config-file=${glanceRegistryConf}";
+      };
+    };
+    systemd.services.glance-api = {
+      description = "OpenStack Glance API Daemon";
+      after = [ "glance-registry.service" "rabbitmq.service" "mysql.service" "network.target"];
+      path = [ cfg.package pkgs.mysql ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        PermissionsStartOnly = true; # preStart must be run as root
+        User = "glance";
+        Group = "glance";
+        ExecStart = "${cfg.package}/bin/glance-api --config-file=${glanceApiConf}";
+      };
+    };
+  };
+
+}
diff --git a/nixos/modules/virtualisation/keystone.nix b/nixos/modules/virtualisation/keystone.nix
new file mode 100644
index 000000000000..ff6b58ffa38c
--- /dev/null
+++ b/nixos/modules/virtualisation/keystone.nix
@@ -0,0 +1,111 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.virtualisation.keystone;
+  keystoneConf = pkgs.writeText "keystone.conf" ''
+    [DEFAULT]
+    # TODO: openssl rand -hex 10
+    admin_token = SuperSecreteKeystoneToken
+    policy_file=${cfg.package}/etc/policy.json
+
+    [database]
+    connection = mysql://keystone:keystone@localhost/keystone
+
+    [paste_deploy]
+    config_file = ${cfg.package}/etc/keystone-paste.ini
+
+    ${cfg.extraConfig}
+  '';
+in {
+
+  options.virtualisation.keystone = {
+    package = mkOption {
+      type = types.package;
+      example = literalExample "pkgs.keystone";
+      description = ''
+        Keystone package to use.
+      '';
+    };
+
+    # TODO: s/Nova/Keystone/
+    enableSingleNode = mkOption {
+      default = false;
+      type = types.bool;
+      description = ''
+        This option enables Nova, also known as OpenStack Compute,
+        a cloud computing system, as a single-machine
+        installation.  That is, all of Nova's components are
+        enabled on this machine, using SQLite as Nova's database.
+        This is useful for evaluating and experimenting with Nova.
+        However, for a real cloud computing environment, you'll
+        want to enable some of Nova's services on other machines,
+        and use a database such as MySQL.
+      '';
+    };
+
+    databaseConnection = mkOption {
+      type = types.string;
+      description = ''
+      '';
+    };
+
+    extraConfig = mkOption {
+      default = "";
+      type = types.lines;
+      description = ''
+        Additional text appended to <filename>keystone.conf</filename>,
+        the main Keystone configuration file.
+      '';
+    };
+  };
+
+
+  config = mkIf cfg.enableSingleNode {
+    # Note: when changing the default, make it conditional on
+    # ‘system.stateVersion’ to maintain compatibility with existing
+    # systems!
+    virtualisation.keystone.package = mkDefault pkgs.keystone;
+
+    services.mysql.enable = mkDefault true;
+    services.mysql.package = mkDefault pkgs.mysql;
+
+    users.extraUsers = [{
+      name = "keystone";
+      group = "keystone";
+    }];
+    users.extraGroups = [{
+      name = "keystone";
+    }];
+
+    systemd.services.keystone-all = {
+        description = "OpenStack Keystone Daemon";
+        after = [ "mysql.service" "network.target"];
+        path = [ cfg.package pkgs.mysql ];
+        wantedBy = [ "multi-user.target" ];
+        preStart = ''
+          mkdir -m 755 -p /var/lib/keystone
+
+          # TODO: move out of here
+          mysql -u root -N -e "create database keystone;" || true
+          mysql -u root -N -e "GRANT ALL PRIVILEGES ON keystone.* TO 'keystone'@'localhost' IDENTIFIED BY 'keystone';"
+          mysql -u root -N -e "GRANT ALL PRIVILEGES ON keystone.* TO 'keystone'@'%' IDENTIFIED BY 'keystone';"
+
+          # Initialise the database
+          ${cfg.package}/bin/keystone-manage --config-file=${keystoneConf} db_sync
+
+          # Set up the keystone's PKI infrastructure
+          ${cfg.package}/bin/keystone-manage --config-file=${keystoneConf} pki_setup --keystone-user keystone --keystone-group keystone
+        '';
+        serviceConfig = {
+          PermissionsStartOnly = true; # preStart must be run as root
+          TimeoutStartSec = "600"; # 10min for initial db migrations
+          User = "keystone";
+          Group = "keystone";
+          ExecStart = "${cfg.package}/bin/keystone-all --config-file=${keystoneConf}";
+        };
+      };
+  };
+
+}
diff --git a/nixos/modules/virtualisation/neutron.nix b/nixos/modules/virtualisation/neutron.nix
new file mode 100644
index 000000000000..4bfd871f75d2
--- /dev/null
+++ b/nixos/modules/virtualisation/neutron.nix
@@ -0,0 +1,232 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.virtualisation.neutron;
+  rootwrapConf = pkgs.writeText "rootwrap.conf" ''
+    [DEFAULT]
+    # List of directories to load filter definitions from (separated by ',').
+    # These directories MUST all be only writeable by root !
+    filters_path=${cfg.package}/etc/neutron/rootwrap.d
+
+    # List of directories to search executables in, in case filters do not
+    # explicitely specify a full path (separated by ',')
+    # If not specified, defaults to system PATH environment variable.
+    # These directories MUST all be only writeable by root !
+    exec_dirs=/run/current-system/sw/bin/,${utils_env}/bin,${pkgs.coreutils}/bin
+
+    # Enable logging to syslog
+    # Default value is False
+    use_syslog=False
+
+    # Which syslog facility to use.
+    # Valid values include auth, authpriv, syslog, local0, local1...
+    # Default value is 'syslog'
+    syslog_log_facility=syslog
+
+    # Which messages to log.
+    # INFO means log all usage
+    # ERROR means only log unsuccessful attempts
+    syslog_log_level=ERROR
+  '';
+  ml2PluginConf = pkgs.writeText "ml2.conf" ''
+    [ml2]
+    type_drivers = flat,vlan
+    tenant_network_types =
+    mechanism_drivers = linuxbridge
+    extension_drivers = port_security
+
+    [ml2_type_flat]
+    flat_networks = public
+
+    [securitygroup]
+    enable_ipset = True
+
+    [linux_bridge]
+    # TODO: changeme
+    physical_interface_mappings = public:eth1
+
+    [vxlan]
+    enable_vxlan = False
+
+    [agent]
+    prevent_arp_spoofing = True
+
+    [securitygroup]
+    enable_security_group = True
+    firewall_driver = neutron.agent.linux.iptables_firewall.IptablesFirewallDriver
+
+  '';
+  neutronConf = pkgs.writeText "neutron.conf" ''
+    [DEFAULT]
+    policy_file=${cfg.package}/etc/neutron/policy.json
+    core_plugin = ml2
+    service_plugins =
+    auth_strategy = keystone
+    allow_overlapping_ips = True
+    dhcp_agents_per_network = 1
+    interface_driver = neutron.agent.linux.interface.BridgeInterfaceDriver
+    dhcp_driver = neutron.agent.linux.dhcp.Dnsmasq
+    enable_isolated_metadata = True
+
+    # TODO: changeme
+    metadata_proxy_shared_secret = METADATA_SECRET
+
+    notify_nova_on_port_status_changes = True
+    notify_nova_on_port_data_changes = True
+    nova_metadata_ip = controller
+    nova_url = http://localhost:8774/v2
+    nova_admin_username = nova
+    nova_admin_password = asdasd
+    nova_admin_auth_url = http://localhost:35357/v2.0
+
+    api_paste_config = ${cfg.package}/etc/neutron/api-paste.ini
+
+    [nova]
+    region_name = RegionOne
+    project_domain_id = default
+    project_name = service
+    user_domain_id = default
+    password = asdasd
+    username = nova
+    auth_url = http://localhost:35357
+    auth_plugin = password
+
+    [agent]
+    root_helper=/var/setuid-wrappers/sudo ${cfg.package}/bin/neutron-rootwrap ${rootwrapConf}
+
+    [keystone_authtoken]
+    auth_uri = http://localhost:5000
+    auth_url = http://localhost:35357
+    auth_plugin = password
+    project_name = service
+    project_domain_id = default
+    user_domain_id = default
+    username = neutron
+    password = asdasd
+
+    [database]
+    connection = mysql://neutron:neutron@localhost/neutron
+
+    [oslo_concurrency]
+    lock_path = /var/lock/neutron
+
+    [oslo_messaging_rabbit]
+    rabbit_host = localhost
+  '';
+  utils_env = pkgs.buildEnv {
+    name = "utils";
+    paths = with pkgs; [cfg.package ebtables bridge-utils iproute procps conntrack_tools iputils dnsmasq coreutils iptables ipset ];
+  };
+in {
+  options.virtualisation.neutron = {
+    package = mkOption {
+      type = types.package;
+      example = literalExample "pkgs.neutron";
+      description = ''
+        Neutron package to use.
+      '';
+    };
+
+    # TODO: s/Nova/Neutron/
+    enableSingleNode = mkOption {
+      default = false;
+      type = types.bool;
+      description = ''
+        This option enables Nova, also known as OpenStack Compute,
+        a cloud computing system, as a single-machine
+        installation.  That is, all of Nova's components are
+        enabled on this machine, using SQLite as Nova's database.
+        This is useful for evaluating and experimenting with Nova.
+        However, for a real cloud computing environment, you'll
+        want to enable some of Nova's services on other machines,
+        and use a database such as MySQL.
+      '';
+    };
+  };
+
+
+  config = mkIf cfg.enableSingleNode {
+    # Note: when changing the default, make it conditional on
+    # ‘system.stateVersion’ to maintain compatibility with existing
+    # systems!
+    virtualisation.neutron.package = mkDefault pkgs.neutron;
+
+    # See https://wiki.openstack.org/wiki/Rootwrap
+    security.sudo.enable = true;
+    security.sudo.extraConfig = ''
+      neutron ALL = (root) NOPASSWD: ${cfg.package}/bin/neutron-rootwrap ${rootwrapConf} *
+    '';
+
+    users.extraUsers = [{
+      name = "neutron";
+      group = "neutron";
+    }];
+    users.extraGroups = [{
+      name = "neutron";
+    }];
+
+    systemd.services.neutron-server = {
+      description = "OpenStack Neutron Daemon";
+      after = [ "rabbitmq.service" "mysql.service" "network.target"];
+      path = [ cfg.package pkgs.mysql ];
+      wantedBy = [ "multi-user.target" ];
+      preStart = ''
+        mkdir -p /var/lock/neutron /var/lib/neutron
+        chown neutron:neutron /var/lock/neutron/ /var/lib/neutron
+
+        # TODO: move out of here
+        mysql -u root -N -e "create database neutron;" || true
+        mysql -u root -N -e "GRANT ALL PRIVILEGES ON neutron.* TO 'neutron'@'localhost' IDENTIFIED BY 'neutron';"
+        mysql -u root -N -e "GRANT ALL PRIVILEGES ON neutron.* TO 'neutron'@'%' IDENTIFIED BY 'neutron';"
+
+        # Initialise the database
+        ${cfg.package}/bin/neutron-db-manage --config-file ${neutronConf} --config-file ${ml2PluginConf} upgrade head
+      '';
+      serviceConfig = {
+        TimeoutStartSec = "600"; # 10min for initial db migrations
+        ExecStart = "${cfg.package}/bin/neutron-server --config-file=${neutronConf} --config-file=${ml2PluginConf}";
+      };
+    };
+
+    systemd.services.neutron-dhcp-agent = {
+      description = "OpenStack Neutron DHCP Agent";
+      after = [ "rabbitmq.service" "neutron-server.service" "mysql.service" "network.target"];
+      path = [ utils_env pkgs.coreutils  ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        User = "neutron";
+        Group = "neutron";
+        ExecStart = "${cfg.package}/bin/neutron-dhcp-agent --config-file=${neutronConf} --config-file=${ml2PluginConf}";
+      };
+    };
+
+    systemd.services.neutron-metadata-agent = {
+      description = "OpenStack Neutron Metadata Agent";
+      after = [ "rabbitmq.service" "neutron-server.service" "mysql.service" "network.target"];
+      path = [ cfg.package pkgs.mysql ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        User = "neutron";
+        Group = "neutron";
+        ExecStart = "${cfg.package}/bin/neutron-metadata-agent --config-file=${neutronConf} --config-file=${ml2PluginConf}";
+      };
+    };
+
+    systemd.services.neutron-linuxbridge-agent = {
+      description = "OpenStack Neutron LinuxBridge Agent";
+      after = [ "rabbitmq.service" "neutron-server.service" "mysql.service" "network.target"];
+      path = [ utils_env ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        User = "neutron";
+        Group = "neutron";
+        ExecStart = "${cfg.package}/bin/neutron-linuxbridge-agent --config-file=${neutronConf} --config-file=${ml2PluginConf}";
+      };
+    };
+
+
+  };
+
+}
diff --git a/nixos/modules/virtualisation/nova.nix b/nixos/modules/virtualisation/nova.nix
index f356445abe46..7b12d064a52b 100644
--- a/nixos/modules/virtualisation/nova.nix
+++ b/nixos/modules/virtualisation/nova.nix
@@ -1,35 +1,146 @@
-# Module for Nova, a.k.a. OpenStack Compute.
-
 { config, lib, pkgs, ... }:
 
 with lib;
 
 let
-
   cfg = config.virtualisation.nova;
-
-  nova = pkgs.nova;
-
-  novaConf = pkgs.writeText "nova.conf"
-    ''
-      --nodaemon
-      --verbose
-      ${cfg.extraConfig}
-    '';
-
-in
-
-{
-
-  ###### interface
-
+  rootwrapConf =  pkgs.writeText "nova-rootwrap.conf" ''
+    [DEFAULT]
+    filters_path=${cfg.package}/etc/nova/rootwrap.d
+
+    # List of directories to search executables in, in case filters do not
+    # explicitely specify a full path (separated by ',')
+    # If not specified, defaults to system PATH environment variable.
+    # These directories MUST all be only writeable by root !
+    exec_dirs=${pkgs.iptables}/bin,${pkgs.iputils}/bin
+
+    # Enable logging to syslog
+    # Default value is False
+    use_syslog=False
+
+    # Which syslog facility to use.
+    # Valid values include auth, authpriv, syslog, local0, local1...
+    # Default value is 'syslog'
+    syslog_log_facility=syslog
+
+    # Which messages to log.
+    # INFO means log all usage
+    # ERROR means only log unsuccessful attempts
+    syslog_log_level=ERROR
+  '';
+  novaConf = pkgs.writeText "nova.conf" ''
+    [DEFAULT]
+    dhcpbridge_flagfile = ${cfg.package}/etc/nova/nova.conf
+    dhcpbridge = ${cfg.package}/bin/nova-dhcpbridge
+    state_path = /var/lib/nova
+    force_dhcp_release = True
+    iscsi_helper = tgtadm
+    libvirt_use_virtio_for_bridges = True
+    connection_type = libvirt
+    rootwrap_config = ${rootwrapConf}
+    ec2_private_dns_show_ip = True
+    api_paste_config = ${cfg.package}/etc/nova/api-paste.ini
+    policy_file=${cfg.package}/etc/nova/policy.json
+    volumes_path = /var/lib/nova/volumes
+    enabled_apis = osapi_compute,metadata
+    network_api_class = nova.network.neutronv2.api.API
+    firewall_driver = nova.virt.firewall.NoopFirewallDriver
+    security_group_api = neutron
+    linuxnet_interface_driver = nova.network.linux_net.NeutronLinuxBridgeInterfaceDriver
+    auth_strategy = keystone
+    force_config_drive = always
+    fixed_ip_disassociate_timeout = 30
+    enable_instance_password = False
+    service_neutron_metadata_proxy = True
+    neutron_metadata_proxy_shared_secret = openstack
+    mkisofs_cmd = ${pkgs.cdrkit}/bin/genisoimage
+
+    # nova-compute
+    compute_driver = libvirt.LibvirtDriver
+
+    [database]
+    connection = mysql://nova:nova@localhost/nova
+
+    [glance]
+    host = localhost
+
+    [keystone_authtoken]
+    auth_uri = http://localhost:5000
+    auth_url = http://localhost:35357
+    auth_plugin = password
+    project_name = service
+    project_domain_id = default
+    user_domain_id = default
+    username = nova
+    password = asdasd
+
+    [neutron]
+    url=http://localhost:9696
+    admin_username = neutron
+    admin_password = asdasd
+    admin_tenant_name = service
+    admin_auth_url = http://localhost:5000/v2.0
+    auth_strategy = keystone
+    region_name = RegionOne
+    service_metadata_proxy = True
+    metadata_proxy_shared_secret = METADATA_SECRET
+
+    [oslo_concurrency]
+    lock_path = /var/lock/nova
+
+    [libvirt]
+    virt_type = qemu
+
+    [oslo_messaging_rabbit]
+    rabbit_host = localhost
+    ${cfg.extraConfig}
+  '';
+  loggingConf = pkgs.writeText "logging-nova-api.conf"  ''
+    [loggers]
+    keys = nova, root
+
+    [handlers]
+    keys = stderr
+
+    [formatters]
+    keys = default
+
+    [handler_stderr]
+    class = StreamHandler
+    args = (sys.stderr,)
+    level = NOTSET
+    formatter = default
+
+    [logger_root]
+    level = WARNING
+    handlers = stderr
+    formatter = default
+
+    [logger_nova]
+    level = DEBUG
+    handlers = stderr
+    qualname = oslo_concurrency.processutils
+    formatter = default
+
+    [formatter_default]
+    format = %(message)s
+  '';
+in {
   options = {
 
-    virtualisation.nova.enableSingleNode =
-      mkOption {
+    virtualisation.nova = {
+      package = mkOption {
+        type = types.package;
+        example = literalExample "pkgs.nova";
+        description = ''
+          Nova package to use.
+        '';
+      };
+
+      enableSingleNode = mkOption {
         default = false;
-        description =
-          ''
+        type = types.bool;
+        description = ''
             This option enables Nova, also known as OpenStack Compute,
             a cloud computing system, as a single-machine
             installation.  That is, all of Nova's components are
@@ -41,134 +152,131 @@ in
           '';
       };
 
-    virtualisation.nova.extraConfig =
-      mkOption {
+      extraConfig = mkOption {
         default = "";
-        description =
-          ''
+        type = types.lines;
+        description = ''
             Additional text appended to <filename>nova.conf</filename>,
-            the main Nova configuration file.
+            the main Nova configurlmation file.
           '';
       };
-
+    };
   };
 
-
-  ###### implementation
-
   config = mkIf cfg.enableSingleNode {
+    # Note: when changing the default, make it conditional on
+    # ‘system.stateVersion’ to maintain compatibility with existing
+    # systems!
+    virtualisation.nova.package = mkDefault pkgs.nova;
+
+    # See https://wiki.openstack.org/wiki/Rootwrap
+    security.sudo.enable = true;
+    security.sudo.extraConfig = ''
+      nova ALL = (root) NOPASSWD: ${cfg.package}/bin/nova-rootwrap ${rootwrapConf} *
+    '';
 
-    environment.systemPackages = [ nova pkgs.euca2ools pkgs.novaclient ];
-
-    environment.etc =
-      [ { source = novaConf;
-          target = "nova/nova.conf";
-        }
-      ];
+    users.extraUsers = [{
+      name = "nova";
+      group = "nova";
+    }];
+    users.extraGroups = [{
+      name = "nova";
+    }];
 
     # Nova requires libvirtd and RabbitMQ.
-    virtualisation.libvirtd.enable = true;
     services.rabbitmq.enable = true;
 
     # `qemu-nbd' required the `nbd' kernel module.
     boot.kernelModules = [ "nbd" ];
 
-    system.activationScripts.nova =
-      ''
-        mkdir -m 755 -p /var/lib/nova
+    systemd.services.nova-api = {
+      description = "OpenStack Nova API Daemon";
+      after = [ "rabbitmq.service" "mysql.service" "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      preStart = ''
         mkdir -m 755 -p /var/lib/nova/networks
-        mkdir -m 700 -p /var/lib/nova/instances
-        mkdir -m 700 -p /var/lib/nova/keys
-
-        # Allow the CA certificate generation script (called by
-        # nova-api) to work.
-        mkdir -m 700 -p /var/lib/nova/CA /var/lib/nova/CA/private
-
-        # Initialise the SQLite database.
-        ${nova}/bin/nova-manage db sync
-      '';
-
-    # `nova-api' receives and executes external client requests from
-    # tools such as euca2ools.  It listens on port 8773 (XML) and 8774
-    # (JSON).
-    jobs.nova_api =
-      { name = "nova-api";
-
-        description = "Nova API service";
-
-        startOn = "ip-up";
+        mkdir -m 775 -p /var/lib/nova/{instances,keys}
+        mkdir -m 775 -p /var/lock/nova
 
-        # `openssl' is required to generate the CA.  `openssh' is
-        # required to generate key pairs.
-        path = [ pkgs.openssl config.programs.ssh.package pkgs.bash ];
+        chown -R nova:nova /var/lock/nova /var/lib/nova/
 
-        respawn = false;
+        ${pkgs.mysql}/bin/mysql -u root -N -e "CREATE DATABASE nova;" || true
+        ${pkgs.mysql}/bin/mysql -u root -N -e "GRANT ALL PRIVILEGES ON nova.* TO 'nova'@'localhost' IDENTIFIED BY 'nova';"
+        ${pkgs.mysql}/bin/mysql -u root -N -e "GRANT ALL PRIVILEGES ON nova.* TO 'nova'@'%' IDENTIFIED BY 'nova';"
 
-        exec = "${nova}/bin/nova-api --flagfile=${novaConf} --api_paste_config=${nova}/etc/nova/api-paste.ini";
+        # Initialise the database
+        ${cfg.package}/bin/nova-manage --config-file=${novaConf} db sync
+      '';
+      path = with pkgs; [ cfg.package mysql openssl config.programs.ssh.package "/var/setuid-wrappers/" ];
+      serviceConfig = {
+        PermissionsStartOnly = true; # preStart must be run as root
+        TimeoutStartSec = "900"; # 15min for initial db migrations
+        User = "nova";
+        Group = "nova";
+        ExecStart = "${cfg.package}/bin/nova-api --config-file=${novaConf}";
       };
-
-    # `nova-objectstore' is a simple image server.  Useful if you're
-    # not running the OpenStack Imaging Service (Swift).  It serves
-    # images placed in /var/lib/nova/images/.
-    jobs.nova_objectstore =
-      { name = "nova-objectstore";
-
-        description = "Nova Simple Object Store Service";
-
-        startOn = "ip-up";
-
-        preStart =
-          ''
-            mkdir -m 700 -p /var/lib/nova/images
-          '';
-
-        exec = "${nova}/bin/nova-objectstore --flagfile=${novaConf}";
+    };
+
+    # TODO: it fails to generate CA (probably wrong path)
+    /*systemd.services.nova-cert = {
+      description = "OpenStack Nova Cert Daemon";
+      after = [ "nova-api.service" "rabbitmq.service" "mysql.service" "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      path = with pkgs; [ cfg.package mysql openssl ];
+      serviceConfig = {
+        User = "nova";
+        Group = "nova";
+        ExecStart = "${cfg.package}/bin/nova-cert --config-file=${novaConf}";
       };
-
-    # `nova-scheduler' schedules VM execution requests.
-    jobs.nova_scheduler =
-      { name = "nova-scheduler";
-
-        description = "Nova Scheduler Service";
-
-        startOn = "ip-up";
-
-        exec = "${nova}/bin/nova-scheduler --flagfile=${novaConf}";
+    };*/
+
+    systemd.services.nova-consoleauth = {
+      description = "OpenStack Nova ConsoleAuth Daemon";
+      after = [ "nova-api.service" "rabbitmq.service" "mysql.service" "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      path = [ cfg.package pkgs.mysql pkgs.openssl ];
+      serviceConfig = {
+        User = "nova";
+        Group = "nova";
+        ExecStart = "${cfg.package}/bin/nova-consoleauth --config-file=${novaConf}";
       };
-
-    # `nova-compute' starts and manages virtual machines.
-    jobs.nova_compute =
-      { name = "nova-compute";
-
-        description = "Nova Compute Service";
-
-        startOn = "ip-up";
-
-        path =
-          [ pkgs.sudo pkgs.vlan pkgs.nettools pkgs.iptables pkgs.qemu_kvm
-            pkgs.e2fsprogs pkgs.utillinux pkgs.multipath_tools pkgs.iproute
-            pkgs.bridge-utils
-          ];
-
-        exec = "${nova}/bin/nova-compute --flagfile=${novaConf}";
+    };
+
+    systemd.services.nova-conductor = {
+      description = "OpenStack Nova Conductor Daemon";
+      after = [ "nova-api.service" "rabbitmq.service" "mysql.service" "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      path = [ cfg.package pkgs.mysql pkgs.openssl ];
+      serviceConfig = {
+        User = "nova";
+        Group = "nova";
+        ExecStart = "${cfg.package}/bin/nova-conductor --config-file=${novaConf}";
       };
+    };
+
+    systemd.services.nova-scheduler = {
+      description = "OpenStack Nova Scheduler Daemon";
+      after = [ "nova-api.service" "rabbitmq.service" "mysql.service" "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      path = [ cfg.package pkgs.mysql pkgs.openssl ];
+      serviceConfig = {
+        User = "nova";
+        Group = "nova";
+        ExecStart = "${cfg.package}/bin/nova-scheduler --config-file=${novaConf}";
+      };
+    };
 
-    # `nova-network' manages networks and allocates IP addresses.
-    jobs.nova_network =
-      { name = "nova-network";
-
-        description = "Nova Network Service";
-
-        startOn = "ip-up";
-
-        path =
-          [ pkgs.sudo pkgs.vlan pkgs.dnsmasq pkgs.nettools pkgs.iptables
-            pkgs.iproute pkgs.bridge-utils pkgs.radvd
-          ];
+    virtualisation.libvirtd.enable = true;
 
-        exec = "${nova}/bin/nova-network --flagfile=${novaConf}";
+    systemd.services.nova-compute = {
+      description = "OpenStack Nova Scheduler Daemon";
+      after = [ "rabbitmq.service" "mysql.service" "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      path = with pkgs; [ cfg.package qemu bridge-utils procps iproute dnsmasq ];
+      environment.PYTHONPATH = "${pkgs.pythonPackages.libvirt}/${pkgs.python.sitePackages}";
+      serviceConfig = {
+        ExecStart = "${cfg.package}/bin/nova-compute --config-file=${novaConf}";
       };
-
+    };
   };
-
 }
diff --git a/nixos/tests/openstack.nix b/nixos/tests/openstack.nix
new file mode 100644
index 000000000000..9d956f5e357f
--- /dev/null
+++ b/nixos/tests/openstack.nix
@@ -0,0 +1,178 @@
+{ system ? builtins.currentSystem }:
+
+with import ../lib/testing.nix { inherit system; };
+with import ../lib/qemu-flags.nix;
+with pkgs.lib;
+
+let
+  image =
+    (import ../lib/eval-config.nix {
+      inherit system;
+      modules = [
+        ../../nixos/modules/virtualisation/nova-image.nix
+        {
+          boot.initrd.kernelModules = [ "virtio" "virtio_blk" "virtio_pci" "virtio_ring" ];
+          # Hack to make the partition resizing work in QEMU.
+          boot.initrd.postDeviceCommands = mkBefore
+            ''
+              ln -s vda /dev/xvda
+              ln -s vda1 /dev/xvda1
+            '';
+        }
+      ];
+    }).config.system.build.novaImage;
+  bootstrap_sh = pkgs.writeText "bootstrap-openstack.sh" ''
+    set -xe
+    # Keystone
+    ## Create a temporary setup account
+    export OS_TOKEN=SuperSecreteKeystoneToken
+    export OS_URL=http://localhost:35357/v3
+    export OS_IDENTITY_API_VERSION=3
+
+    ## Register keystone service to itself
+    openstack service create --name keystone --description "OpenStack Identity" identity
+    openstack endpoint create --region RegionOne identity public http://localhost:5000/v2.0
+    openstack endpoint create --region RegionOne identity internal http://localhost:5000/v2.0
+    openstack endpoint create --region RegionOne identity admin http://controller:35357/v2.0
+
+    ## Create projects, users and roles for admin project
+    openstack project create --domain default --description "Admin Project" admin
+    openstack user create --domain default --password asdasd admin
+    openstack role create admin
+    openstack role add --project admin --user admin admin
+
+    ## Create service project
+    openstack project create --domain default --description "Service Project" service
+
+    ## Create projects, users and roles for service project
+    openstack project create --domain default --description "Demo Project" demo
+    openstack user create --domain default --password asdasd demo
+    openstack role create user
+    openstack role add --project demo --user demo user
+
+    ## Use adming login
+    unset OS_TOKEN
+    unset OS_URL
+    export OS_PROJECT_DOMAIN_ID=default
+    export OS_USER_DOMAIN_ID=default
+    export OS_PROJECT_NAME=admin
+    export OS_TENANT_NAME=admin
+    export OS_USERNAME=admin
+    export OS_PASSWORD=asdasd
+    export OS_AUTH_URL=http://localhost:35357/v3
+    export OS_IDENTITY_API_VERSION=3
+    export OS_IMAGE_API_VERSION=2
+
+    ## Verify
+    openstack token issue
+
+    # Glance
+    openstack user create --domain default --password asdasd glance
+    openstack role add --project service --user glance admin
+    openstack service create --name glance --description "OpenStack Image service" image
+    openstack endpoint create --region RegionOne image public http://localhost:9292
+    openstack endpoint create --region RegionOne image internal http://localhost:9292
+    openstack endpoint create --region RegionOne image admin http://localhost:9292
+
+    ## Verify
+    glance image-create --name "nixos" --file ${image}/nixos.img --disk-format qcow2 --container-format bare --visibility public
+    glance image-list
+
+    # Nova
+    openstack user create --domain default --password asdasd nova
+    openstack role add --project service --user nova admin
+    openstack service create --name nova --description "OpenStack Compute" compute
+    openstack endpoint create --region RegionOne compute public http://localhost:8774/v2/%\(tenant_id\)s
+    openstack endpoint create --region RegionOne compute internal http://localhost:8774/v2/%\(tenant_id\)s
+    openstack endpoint create --region RegionOne compute admin http://localhost:8774/v2/%\(tenant_id\)s
+
+    ## Verify
+    nova service-list
+    nova endpoints
+    nova image-list
+
+    # Neutron
+    openstack user create --domain default --password asdasd neutron
+    openstack role add --project service --user neutron admin
+    openstack service create --name neutron --description "OpenStack Networking" network
+    openstack endpoint create --region RegionOne network public http://localhost:9696
+    openstack endpoint create --region RegionOne network internal http://localhost:9696
+    openstack endpoint create --region RegionOne network admin http://localhost:9696
+
+    ## Verify
+    neutron ext-list
+    neutron agent-list
+
+    # Create public network
+    neutron net-create public --shared --provider:physical_network public --provider:network_type flat
+    neutron subnet-create public 203.0.113.0/24 --name public --allocation-pool start=203.0.113.101,end=203.0.113.200 --dns-nameserver 8.8.8.8 --gateway 203.0.113.1
+
+    # Use Demo account
+    export OS_PROJECT_DOMAIN_ID=default
+    export OS_USER_DOMAIN_ID=default
+    export OS_PROJECT_NAME=demo
+    export OS_TENANT_NAME=demo
+    export OS_USERNAME=demo
+    export OS_PASSWORD=asdasd
+    export OS_AUTH_URL=http://localhost:5000/v3
+    export OS_IDENTITY_API_VERSION=3
+    export OS_IMAGE_API_VERSION=2
+
+    # Launch an instance
+    ssh-keygen -q -N "" -f id_rsa
+    nova keypair-add --pub-key id_rsa.pub mykey
+    nova keypair-list
+    nova secgroup-add-rule default icmp -1 -1 0.0.0.0/0
+    nova secgroup-add-rule default tcp 22 22 0.0.0.0/0
+    nova boot --flavor m1.tiny --image nixos --security-group default --key-name mykey public-instance
+  '';
+in makeTest {
+  nodes = {
+    allinone = { config, pkgs, ... }:
+    {
+      virtualisation = {
+        keystone.enableSingleNode = true;
+        glance.enableSingleNode = true;
+        neutron.enableSingleNode = true;
+        nova.enableSingleNode = true;
+        # openstack needs 2G, 512M is for the nova VM
+        memorySize = 2560;
+        diskSize = 2 * 1024;
+      };
+
+      boot.kernel.sysctl = {
+        "net.bridge.bridge-nf-call-arptables" = 1;
+        "net.bridge.bridge-nf-call-iptables" = 1;
+        "net.bridge.bridge-nf-call-ip6tables" = 1;
+        "net.bridge.bridge-nf-filter-vlan-tagged" = 0;
+        "net.bridge.bridge-nf-filter-pppoe-tagged" = 0;
+      };
+      boot.kernelModules = [ "br_netfilter" ];
+
+      networking.extraHosts = ''
+        127.0.0.1 controller
+      '';
+
+      environment.systemPackages = with pkgs.pythonPackages; with pkgs; [
+        openstackclient novaclient glanceclient keystoneclient neutronclient
+        # https://github.com/NixOS/nixpkgs/issues/7307#issuecomment-159341755
+        # TODO: patch monotonic
+        binutils gcc
+      ];
+    };
+  };
+
+  testScript = ''
+    startAll;
+
+    $allinone->waitForUnit("keystone-all.service");
+    $allinone->waitForUnit("glance-api.service");
+    $allinone->waitForUnit("neutron-server.service");
+    $allinone->waitForUnit("nova-api.service");
+
+    $allinone->succeed("cat ${bootstrap_sh} > bootstrap.sh");
+    $allinone->succeed("chmod +x bootstrap.sh");
+    $allinone->succeed("source ./bootstrap.sh");
+    $allinone->waitUntilSucceeds("OS_PROJECT_DOMAIN_ID=default OS_USER_DOMAIN_ID=default OS_PROJECT_NAME=demo OS_TENANT_NAME=demo OS_USERNAME=demo OS_PASSWORD=asdasd OS_AUTH_URL=http://localhost:5000/v3 nova list") =~ /ACTIVE/;
+  '';
+}
