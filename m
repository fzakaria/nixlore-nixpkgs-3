From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] broken darwin packages (f)
Date: Wed, 03 Oct 2018 04:22:28 +0000
Message-ID: <47366.rc222177447@nixpkgs.nixlore.dev>
In-Reply-To: <47366.patch.cd78d0cc3ff9@nixpkgs.nixlore.dev>
References: <47366@nixpkgs.nixlore.dev> <47366.patch.cd78d0cc3ff9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47366#discussion_r222177447
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/flpsed/default.nix b/pkgs/applications/editors/flpsed/default.nix
> @@ -1,4 +1,4 @@
> -{stdenv, fetchurl, fltk13, ghostscript}:
> +{ stdenv, fetchurl, fltk13, ghostscript, xlibs }:

@xeji @LnL7 
This breaks evaluation with `allowAliases = false`. For example,
```
nix-env -qa flpsed -f . --attr-path --arg config '{ allowAliases = false; }'
```
I'm also confused why this is here, because it's not being used in the derivation.
