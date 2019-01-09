From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nslcd: restart when nslcd.conf changes and let pwdutils tools use libnss_ldap.so
Date: Wed, 09 Jan 2019 11:42:21 +0000
Message-ID: <46792.rc246351872@nixpkgs.nixlore.dev>
In-Reply-To: <46792.patch.7c7ab21b989b@nixpkgs.nixlore.dev>
References: <46792@nixpkgs.nixlore.dev> <46792.patch.7c7ab21b989b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46792#discussion_r246351872
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ldap.nix b/nixos/tests/ldap.nix
> @@ -61,28 +54,237 @@ in
> [...]
> +            by * read
> +          olcAccess: to dn.base="cn=Subschema"
> +            by * read
> +
> +          dn: olcDatabase=config,cn=config
> +          objectClass: olcDatabaseConfig
> +          olcRootDN: cn=admin,cn=config
> +          #olcRootPW:

```suggestion
          #olcRootPW:
```
trailing whitespace
