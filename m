From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bidirectional container access
Date: Tue, 10 Apr 2018 09:41:46 +0000
Message-ID: <16754.c380039059@nixpkgs.nixlore.dev>
In-Reply-To: <16754@nixpkgs.nixlore.dev>
References: <16754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16754#issuecomment-380039059
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To overcome this issue, I've created an abstraction over NixOS containers:
```
{ pkgs, lib, config, ... }:
with lib;
with builtins;
let
  cfg = config.app-containers;

  defaultSubnet = "192.168.0";
  bridgeName = "br0";
  # This doesn't allow merge values, but allows duplicates
  customStrType = with import <nixpkgs/lib>; mkOptionType {
      name = "str";
      check = isString;
      merge = mergeEqualOption;
    };

  commonContainerHosts = concatMapStringsSep "\n"
     (x: "${x.ip} ${x.containerName}")
     (attrValues cfg);

  appOptions =  { name, config, ... }: {
    options = {
      containerName = mkOption {
        default = name;
      };
      ip = mkOption {
        type = customStrType;
      };
      deployment = mkOption { default = {}; };
      extraConfig = mkOption { default = {}; };
      subnet = mkOption {
        type = customStrType;
        default = defaultSubnet;
      };
    };
    config = {
      containerName = mkDefault name;
    };
  };

  genContainer = parentCfg: {
    autoStart = true;
    privateNetwork = true;
    hostBridge = bridgeName;
    localAddress = parentCfg.ip + "/24";

    config = lib.mkMerge [
      ({
        imports = [
          <nixpkgs/nixos/modules/profiles/headless.nix>
          <nixpkgs/nixos/modules/profiles/minimal.nix>
        ];
        networking.defaultGateway = "${parentCfg.subnet}.1";
        networking.extraHosts = commonContainerHosts + "\n" + ''
          ${parentCfg.subnet}.1 ${config.networking.hostName}
        '';
      })
      parentCfg.extraConfig
    ];
  } // parentCfg.deployment;

in {

  options = {
    app-containers = mkOption {
      type = with types; attrsOf (submodule appOptions);
    };
  };

  config = mkIf (attrNames cfg != []) {

    # Each container takes at least 4 inotify file handles. We start MANY of them
    boot.kernel.sysctl."fs.inotify.max_user_instances" = 2048;

    # Containers should be able to access Internet
    networking.nat.enable = true;
    networking.nat.internalInterfaces = [ "ve-+" "vb-+" "br0" ];

    assertions =
      let allIPs = foldl' (a: b: a // { "${b.ip}" = if hasAttr "${b.ip}" a then "non-unique" else "";}) {} (attrValues cfg);
    in [ {
      assertion = all (x: x == "") (attrValues allIPs);
      message = "You should specify unique IPs! " + concatStringsSep ", " (mapAttrsToList (n: v: "${n} ${v}") allIPs);
    } ];

    networking.bridges.${bridgeName}.interfaces = [];
    networking.interfaces.${bridgeName}.ip4 = [ { address = "${defaultSubnet}.1"; prefixLength = 24; } ];
    networking.extraHosts = commonContainerHosts;

    containers =
      foldl'
        (a: x: a // { "${x.containerName}" = genContainer x; })
        { }
        (attrValues cfg);

  };

}
```
Which is then used like this:
```
  app-containers.test4 = {
    ip = "192.168.0.2";
  };
  app-containers.test5 = {
    ip = "192.168.0.3";
  };
```
The trick here is to populate `/etc/hosts` in each container, so each new added container makes static changes to all containers:
```
[root@test4:~]# cat /etc/hosts
127.0.0.1  localhost
::1  localhost


192.168.0.2 test4
192.168.0.3 test5
192.168.0.1 station
```
