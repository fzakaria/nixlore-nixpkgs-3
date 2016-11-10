From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Thu, 10 Nov 2016 13:43:17 +0000
Message-ID: <16540.rc87395447@nixpkgs.nixlore.dev>
In-Reply-To: <16540.patch.fc1f6f55ea6c@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.patch.fc1f6f55ea6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r87395447
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/developer.nix b/pkgs/development/tools/xcbuild/developer.nix
> @@ -0,0 +1,18 @@
> +{ stdenv, platform, toolchain, xcbuild, writeText }:
> +
> +stdenv.mkDerivation {
> +  name = "Xcode.app";

Seems like a bit of an odd name for the derivation! I'm not sure what this is doing, actually. It's just tying together the `xcbuild` specs with the toolchain spec and so on? Given that you're `cp`ing from `xcbuild`, could it just be a separate output on the original `xcbuild` derivation?
