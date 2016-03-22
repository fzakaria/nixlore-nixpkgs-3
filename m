From: "ryanartecona" <ryanartecona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gobject-introspection wants to use darwin host otool instead of our stdenv one
Date: Tue, 22 Mar 2016 17:41:52 +0000
Message-ID: <12670.c199929576@nixpkgs.nixlore.dev>
In-Reply-To: <12670@nixpkgs.nixlore.dev>
References: <12670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12670#issuecomment-199929576
X-GitHub-Login: ryanartecona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit a couple packages which depended on the now-broken-on-darwin gobject-introspection, and tried my hand at seeing what was up.

I hit a few dead ends, but eventually discovered that the nixpkgs-installed otool itself looks to be to blame:

```
[nix-shell:~/Code/Nix/nixpkgs/gobject-introspection-1.46.0]$ otool -L `which otool`
/nix/store/hcndf7g6b47acpvmpnxjm55nizss2lcz-otool/bin/otool:
    /usr/lib/libxcselect.dylib (compatibility version 1.0.0, current version 1.0.0)
    /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1213.0.0)
```
