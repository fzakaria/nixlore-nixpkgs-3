From: "Enteee" <Enteee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] x11idle: update version, repository
Date: Sun, 22 Mar 2020 21:16:11 +0000
Message-ID: <35676.rc396141808@nixpkgs.nixlore.dev>
In-Reply-To: <35676.patch.f8b0e53f768a@nixpkgs.nixlore.dev>
References: <35676@nixpkgs.nixlore.dev> <35676.patch.f8b0e53f768a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35676#discussion_r396141808
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/x11idle/default.nix b/pkgs/tools/misc/x11idle/default.nix
> @@ -1,12 +1,13 @@
> -{ stdenv, fetchgit, libXScrnSaver, libX11 }:
> +{ stdenv, xlibs, fetchurl, libXScrnSaver, libX11 }:

remove unneeded `xlibs`:

```suggestion
{ stdenv, fetchurl, libXScrnSaver, libX11 }:
```

this should also make the build pass.
