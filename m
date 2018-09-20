From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nslcd: restart when nslcd.conf changes and let pwdutils tools use libnss_ldap.so
Date: Thu, 20 Sep 2018 23:07:26 +0000
Message-ID: <46792.rc219344423@nixpkgs.nixlore.dev>
In-Reply-To: <46792.rc218994380@nixpkgs.nixlore.dev>
References: <46792@nixpkgs.nixlore.dev> <46792.rc218994380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46792#discussion_r219344423
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/ldap.nix b/nixos/modules/config/ldap.nix
> @@ -214,6 +214,9 @@ in
>        if cfg.daemon.enable then nss_pam_ldapd else nss_ldap
>      );
>  
> +    # Let pwdutils tools query nslcd through lbnss_ldap.so.
> +    environment.sessionVariables.LD_LIBRARY_PATH = config.system.nssModules.path;

But here it's not `nslcd` which is missing `libnss_ldap.so`, it's `glibc`'s utilities like `getent` or `passwd`, which, as far as I can understand, need to load `libnss_ldap.so` to reach `nslcd`.
Like in this 2012 bug on Ubuntu: https://bugs.launchpad.net/ubuntu/+source/libnss-ldap/+bug/1022903
Maybe those utilities can be listed and wrapped to set the correct `LD_LIBRARY_PATH`, maybe there is another mechanism for that kind of situation. I don't know. Meanwhile, a system wide `LD_LIBRARY_PATH` does the job :s
