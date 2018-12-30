From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nslcd: restart when nslcd.conf changes and let pwdutils tools use libnss_ldap.so
Date: Sun, 30 Dec 2018 12:06:12 +0000
Message-ID: <46792.rc244532236@nixpkgs.nixlore.dev>
In-Reply-To: <46792.rc244518254@nixpkgs.nixlore.dev>
References: <46792@nixpkgs.nixlore.dev> <46792.rc244518254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46792#discussion_r244532236
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/ldap.nix b/nixos/modules/config/ldap.nix
> @@ -242,6 +245,7 @@ in
>            ''}
>          '';
>  
> +        restartTriggers = [ nslcdConfig.source ];

> So is setting LD_LIBRARY_PATH still needed for nslcd? If no, please drop that line.
> If yes, please do in systemd.services.nslcd, but not system-wide.

Line dropped. My setting of `LD_LIBRARY_PATH` was for `getent`/`passwd` not for `nslcd` per se, but as far as I can test it's no longer needed, at least now than `nscd` caching is no longer in the way (https://github.com/NixOS/nixpkgs/pull/50316). Moreover both `nscd` and `nslcd` already have a custom `LD_LIBRARY_PATH` loading `libnss_ldap.so`:
- https://github.com/NixOS/nixpkgs/blob/e71241793671c11498c388bde8a3de2d89fde25e/nixos/modules/services/system/nscd.nix#L52
- https://github.com/NixOS/nixpkgs/blob/bf7d1b538d0325452a5ae7bd1a8abff1e5c784f1/pkgs/tools/networking/nss-pam-ldapd/default.nix#L31

I've force-pushed two commits, one to restart `nslcd` on config change, and one to use `systemd`'s `RuntimeDirectory`.
