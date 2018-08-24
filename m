From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vk-messenger: init
Date: Fri, 24 Aug 2018 20:12:28 +0000
Message-ID: <45605.rc212742983@nixpkgs.nixlore.dev>
In-Reply-To: <45605.patch.f086c4bb339e@nixpkgs.nixlore.dev>
References: <45605@nixpkgs.nixlore.dev> <45605.patch.f086c4bb339e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45605#discussion_r212742983
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/vk-messenger/default.nix b/pkgs/applications/networking/instant-messengers/vk-messenger/default.nix
> @@ -0,0 +1,53 @@
> +{ stdenv, fetchurl, dpkg, autoPatchelfHook
> +, xorg, gtk2, gnome2, nss, alsaLib
> +, udev, libnotify }:
> +
> +stdenv.mkDerivation rec {
> +  name = "vk-messenger-3.9.0";
> +  src = {
> +    name = "${name}.deb";

Use `let`.
