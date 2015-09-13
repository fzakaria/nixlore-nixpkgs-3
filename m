From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] update xtreemfs and add nixos module
Date: Sun, 13 Sep 2015 13:02:44 +0000
Message-ID: <9839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9839
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- repackage xtreemfs
- nixos module

cc @offlinehacker and package maintainer @7c6f434c

I was testing with this configuration (ssl and replication with two servers):
```
services = {
  xtreemfs = {
    enable = true;
    dir = {
      uuid = "0a7b017c-4e27-41f5-991a-dd80aa3b2106";
      extraConfig = ''
        ssl.enabled = true
        ssl.protocol = tlsv12
        ssl.service_creds.pw = <passphrase>
        ssl.service_creds.container = pkcs12
        ssl.service_creds = /etc/xos/xtreemfs/truststore/certs/dir.p12
        ssl.trusted_certs = /etc/xos/xtreemfs/truststore/certs/trusted.jks
        ssl.trusted_certs.pw = <jks_passphrase>
        ssl.trusted_certs.container = jks
      '';
      replication = {
        enable = true;
        extraConfig = ''
          babudb.repl.participant.0 = 192.168.0.11
          babudb.repl.participant.0.port = 35676
          babudb.repl.participant.1 = 192.168.0.10
          babudb.repl.participant.1.port = 35676
          babudb.repl.sync.n = 1
          babudb.ssl.enabled = true
          babudb.ssl.protocol = tlsv12
          babudb.ssl.service_creds = /etc/xos/xtreemfs/truststore/certs/osd.p12
          babudb.ssl.service_creds.pw = <passphrase>
          babudb.ssl.service_creds.container = pkcs12
          babudb.ssl.trusted_certs = /etc/xos/xtreemfs/truststore/certs/trusted.jks
          babudb.ssl.trusted_certs.pw = <jks_passphrase>
          babudb.ssl.trusted_certs.container = jks
          babudb.ssl.authenticationWithoutEncryption = false
        '';
      };
    };
    mrc = {
      uuid = "1c84471d-0337-4165-9572-fb865b4aee8f";
      extraConfig = ''
        osd_check_interval = 300
        no_atime = true
        local_clock_renewal = 0
        remote_time_sync = 30000
        authentication_provider = org.xtreemfs.common.auth.NullAuthProvider
        capability_secret = <secret>
        dir_service.host = 192.168.0.11
        dir_service.port = 32638
        dir_service.1.host = 192.168.0.10
        dir_service.1.port = 32638
        ssl.enabled = true
        ssl.protocol = tlsv12
        ssl.service_creds.pw = <passphrase>
        ssl.service_creds.container = pkcs12
        ssl.service_creds = /etc/xos/xtreemfs/truststore/certs/mrc.p12
        ssl.trusted_certs = /etc/xos/xtreemfs/truststore/certs/trusted.jks
        ssl.trusted_certs.pw = <jks_passphrase>
        ssl.trusted_certs.container = jks
      '';
      replication = {
        enable = true;
        extraConfig = ''
          babudb.repl.participant.0 = 192.168.0.11
          babudb.repl.participant.0.port = 35678
          babudb.repl.participant.1 = 192.168.0.10
          babudb.repl.participant.1.port = 35678
          babudb.repl.sync.n = 1
          babudb.ssl.enabled = true
          babudb.ssl.protocol = tlsv12
          babudb.ssl.service_creds = /etc/xos/xtreemfs/truststore/certs/osd.p12
          babudb.ssl.service_creds.pw = <passphrase>
          babudb.ssl.service_creds.container = pkcs12
          babudb.ssl.trusted_certs = /etc/xos/xtreemfs/truststore/certs/trusted.jks
          babudb.ssl.trusted_certs.pw = <jks_passphrase>
          babudb.ssl.trusted_certs.container = jks
          babudb.ssl.authenticationWithoutEncryption = false
        '';
      };
    };
    osd = {
        uuid = "d189172c-3f67-4d1f-87c6-d9fb1f826547";
        extraConfig = ''
          dir_service.host = 192.168.0.11
          dir_service.port = 32638
          dir_service.1.host = 192.168.0.10
          dir_service.1.port = 32638
          local_clock_renewal = 0
          remote_time_sync = 30000
          report_free_space = true
          capability_secret = <secret>
          ssl.enabled = true
          ssl.service_creds.pw = <passphrase>
          ssl.service_creds.container = pkcs12
          ssl.service_creds = /etc/xos/xtreemfs/truststore/certs/osd.p12
          ssl.trusted_certs = /etc/xos/xtreemfs/truststore/certs/trusted.jks
          ssl.trusted_certs.pw = <jks_passphrase>
          ssl.trusted_certs.container = jks
        '';
      };
    };
  };
};
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9839
base-commit: f46fe7b909a4385c576e1ac612b5b8e076a3b338
