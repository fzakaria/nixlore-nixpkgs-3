From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: init at 1.5.13
Date: Fri, 26 Feb 2021 13:50:14 +0000
Message-ID: <83434.rc583650584@nixpkgs.nixlore.dev>
In-Reply-To: <83434.rc579672254@nixpkgs.nixlore.dev>
References: <83434@nixpkgs.nixlore.dev> <83434.rc579672254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83434#discussion_r583650584
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cryptomator/default.nix b/pkgs/tools/security/cryptomator/default.nix
> @@ -0,0 +1,91 @@
> +{ lib, stdenv, fetchFromGitHub
> +, autoPatchelfHook
> +, fuse, packer
> +, maven, jdk, jre, makeWrapper, glib, wrapGAppsHook
> +}:
> +
> +let

I suppoose they could be moved, but I rahter keep them up there. This way all the parts thet normaly updated during a version bump are in the same place.
