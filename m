From: "grp" <grp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Thu, 10 Nov 2016 21:29:07 +0000
Message-ID: <16540.rc87489355@nixpkgs.nixlore.dev>
In-Reply-To: <16540.rc87395447@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.rc87395447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r87489355
X-GitHub-Login: grp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/developer.nix b/pkgs/development/tools/xcbuild/developer.nix
> @@ -0,0 +1,18 @@
> +{ stdenv, platform, toolchain, xcbuild, writeText }:
> +
> +stdenv.mkDerivation {
> +  name = "Xcode.app";

I'd call it a "developer root" of some kind. "Xcode.app" includes a developer root but also the IDE and such, so might be less clear.
