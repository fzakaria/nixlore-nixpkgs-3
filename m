From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unoconv: 0.6 -> 0.8.2
Date: Thu, 16 Jan 2020 16:35:38 +0000
Message-ID: <77832.rc367523931@nixpkgs.nixlore.dev>
In-Reply-To: <77832.patch.f7a17cb958d8@nixpkgs.nixlore.dev>
References: <77832@nixpkgs.nixlore.dev> <77832.patch.f7a17cb958d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77832#discussion_r367523931
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/unoconv/default.nix b/pkgs/tools/text/unoconv/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchurl, python3, libreoffice-unwrapped, asciidoc, makeWrapper
> +{ stdenv, pkgs, python3, libreoffice-unwrapped, asciidoc, makeWrapper

Don’t take `pkgs` as an input, ever — every package could be accessed using it, but there are reasons we don’t do it and use `callPackage` instead. It’s difficult to override, and I believe it’s more efficient to use `callPackage`.

```suggestion
{ stdenv, fetchFromGitHub, python3, libreoffice-unwrapped, asciidoc, makeWrapper
```
