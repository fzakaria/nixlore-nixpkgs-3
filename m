From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Openldap module declarative contents
Date: Sat, 03 Mar 2018 18:09:13 +0000
Message-ID: <36249.c370167780@nixpkgs.nixlore.dev>
In-Reply-To: <36249@nixpkgs.nixlore.dev>
References: <36249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36249#issuecomment-370167780
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is `services.openldap` supposed to work without a configuration file? (the one generated is empty if `extraConfig` is empty)

It works for me with this (ie. keeping the same `extraConfig` as before and adding the `declarativeContents`):
```nix
{
  services.openldap = {
    enable = true;
    urlList = [ "ldap://127.0.0.1:389/" ];
    extraConfig = ''
      include ${pkgs.openldap}/etc/schema/core.schema
      include ${pkgs.openldap}/etc/schema/cosine.schema
      include ${pkgs.openldap}/etc/schema/inetorgperson.schema
      include ${pkgs.openldap}/etc/schema/nis.schema
  
      database bdb
      suffix dc=gaspard,dc=ninja
      directory /var/db/openldap
      rootdn cn=root,dc=gaspard,dc=ninja
      rootpw [...]
      index cn,sn,uid pres,eq,approx,sub
      index objectClass eq
    '';
    declarativeContents = ''
      dn: dc=gaspard,dc=ninja
      objectClass: domain
      dc: gaspard
     
      dn: ou=users,dc=gaspard,dc=ninja
      objectClass: organizationalUnit
      ou: users
     
      # ...
    '';
  };
}
```
