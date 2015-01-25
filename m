From: "baccenfutter" <baccenfutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Openldap service not starting with extraConfig options
Date: Sun, 25 Jan 2015 19:37:39 +0000
Message-ID: <5960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5960
X-GitHub-Login: baccenfutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be even more wrong with openldap as mentioned in #5955

When I declare openldap as follows:

```
    services.openldap.extraConfig = ''
      include ${pkgs.openldap}/etc/openldap/schema/core.schema
      include ${pkgs.openldap}/etc/openldap/schema/cosine.schema
      include ${pkgs.openldap}/etc/openldap/schema/nis.schema
      include ${pkgs.openldap}/etc/openldap/schema/inetorgperson.schema
      pidfile ${pkgs.openldap}/var/run/slapd.pid
      argsfile ${pkgs.openldap}/var/run/slapd.args
      database    bdb
      suffix      "dc=domain,dc=tld"
      rootdn      "cn=root,dc=domain,dc=tld"
      rootpw      secret
      directory   ${pkgs.openldap}/var/openldap-data
      index       objectClass eq
    '';
```

The service won't start due to:

```
/nix/store/2qv4s7jvnfm6rvanijf09bqd8c5h6d2n-slapd.conf: line 11: invalid path: Read-only file system
```

Shouldn't the slapd.conf be linked to /etc? It is not.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5960
