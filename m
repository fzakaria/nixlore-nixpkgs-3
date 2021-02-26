From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: init at 1.5.13
Date: Fri, 26 Feb 2021 13:49:08 +0000
Message-ID: <83434.rc583649852@nixpkgs.nixlore.dev>
In-Reply-To: <83434.rc579672412@nixpkgs.nixlore.dev>
References: <83434@nixpkgs.nixlore.dev> <83434.rc579672412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83434#discussion_r583649852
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

Will this always be the case? As I explicitly use makeWrapper I think it is better to make the dependency explicit.
