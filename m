From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: init at 1.5.13
Date: Fri, 26 Feb 2021 18:50:40 +0000
Message-ID: <83434.rc583847809@nixpkgs.nixlore.dev>
In-Reply-To: <83434.rc579672412@nixpkgs.nixlore.dev>
References: <83434@nixpkgs.nixlore.dev> <83434.rc579672412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83434#discussion_r583847809
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cryptomator/default.nix b/pkgs/tools/security/cryptomator/default.nix
> @@ -0,0 +1,91 @@
> +{ lib, stdenv, fetchFromGitHub
> +, autoPatchelfHook
> +, fuse, packer
> +, maven, jdk, jre, makeWrapper, glib, wrapGAppsHook

Yes, this is indeed the case.
When wrapper hooks are called, they use the makeWrapper functionalities with some predefined values. So the makeWrapper "library" is present.

Indeed it is a common design pattern (?) in Nix to invoke wrapper hooks and tweak them. None of these invocations call makeWrapper as an extra argument. In other words, there is no added clarity in adding makeWrapper to the arguments.
It would be akin to write `stdenv, gcc`
