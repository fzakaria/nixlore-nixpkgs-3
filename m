From: "fredcy" <fredcy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs does not find my home directory on non-nixos (solution: install nscd)
Date: Fri, 17 Nov 2023 17:28:38 +0000
Message-ID: <12335.c1816817479@nixpkgs.nixlore.dev>
In-Reply-To: <12335@nixpkgs.nixlore.dev>
References: <12335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12335#issuecomment-1816817479
X-GitHub-Login: fredcy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is there any other workaround?
> 
> [NixOS/nix#3356 (comment)](https://github.com/NixOS/nix/issues/3356#issuecomment-917416118)

Thanks. Based on that I was able to get around the problem by invoking emacs this way:

```
nix-shell -p emacs29-nox
LD_LIBRARY_PATH=/nix/store/b5rb6fjjx73n5yg0jin9kcr3hkg5599z-sssd-2.9.3/lib emacs
```

I'm new to nix and couldn't get nix-build to work for sssd (no default.nix), so I just ran `nix-shell -p sssd` to get it to build the package as side effect.  I did the same for nss_ldap, but it turned out to be unnecessary.

I am puzzed that, without LD_LIBRARY_PATH, lsof does not show the emacs process using any any sssd library. With it, I see it using /nix/store/b5rb6fjjx73n5yg0jin9kcr3hkg5599z-sssd-2.9.3/lib/libnss_sss.so.2
