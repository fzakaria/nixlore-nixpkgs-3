From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Thu, 10 Nov 2016 21:19:19 +0000
Message-ID: <16540.rc87487617@nixpkgs.nixlore.dev>
In-Reply-To: <16540.rc87395447@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.rc87395447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r87487617
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/developer.nix b/pkgs/development/tools/xcbuild/developer.nix
> @@ -0,0 +1,18 @@
> +{ stdenv, platform, toolchain, xcbuild, writeText }:
> +
> +stdenv.mkDerivation {
> +  name = "Xcode.app";

The name can be changed but the main reason this is here is that xcbuild/xcodebuild are set up to have a "root dir" kind of thing that all other paths are based on. This corresponds to `/Applicatinos/Xcode.app` if you have Xcode installed. We can definitely try to do something more clever with this like setting it to $out/Developer in wrapper.nix and linking `${xcbuild.raw.specs}` or something like that. The last time I tried something like this, though, it seemed to break everything. That was a while back so maybe it is still worth a try now.
