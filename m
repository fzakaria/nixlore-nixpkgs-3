From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/dysnomia is out of date/broken
Date: Thu, 07 Nov 2019 01:56:32 +0000
Message-ID: <72962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72962
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.mysql.rootPassword` was removed from NixOS, but `dysnomia` still references it.
```
    // lib.optionalAttrs (config.services.mysql.enable) { mysql-database = {
        mysqlPort = config.services.mysql.port;
      } // lib.optionalAttrs cfg.enableAuthentication {
        mysqlUsername = "root";
        mysqlPassword = builtins.readFile (config.services.mysql.rootPassword);
      };
    }
```

@svanderburg are you maintaining `dysnomia` in NixOS? I have some changes I would like to push to the `services.httpd` module which will require at least some minimal changes to your module. I'm planning on changing `services.httpd.virtualHosts` to an attribute set instead of list, like `nginx` does, as well as removing the ability to define a host outside of the set of virtual hosts.

Since this module appears to be broken in the `19.09` release I wanted to make sure you were still interested in maintaining it in nixpkgs before I proceed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72962
