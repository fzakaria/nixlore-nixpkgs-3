From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nslcd: restart when nslcd.conf changes and let pwdutils tools use libnss_ldap.so
Date: Wed, 09 Jan 2019 11:41:40 +0000
Message-ID: <46792.rc246351685@nixpkgs.nixlore.dev>
In-Reply-To: <46792.patch.7c7ab21b989b@nixpkgs.nixlore.dev>
References: <46792@nixpkgs.nixlore.dev> <46792.patch.7c7ab21b989b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46792#discussion_r246351685
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ldap.nix b/nixos/tests/ldap.nix
> @@ -1,55 +1,48 @@
> [...]
>        users.ldap.enable = true;
> -      users.ldap.daemon.enable = useDaemon;
> +      users.ldap.daemon = {
> +        enable = useDaemon;
> +        rootpwmoddn = "cn=admin,${dbSuffix}";
> +        rootpwmodpw = "/etc/nslcd.rootpwmodpw";
> +      };
> +      # XXX: password stored in clear in Nix's store, but this is a test.

```suggestion
      # NOTE: password stored in clear in Nix's store, but this is a test.
```
to match above comment style
