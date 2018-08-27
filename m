From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vk-messenger: init
Date: Mon, 27 Aug 2018 16:55:32 +0000
Message-ID: <45605.rc213042174@nixpkgs.nixlore.dev>
In-Reply-To: <45605.rc212742286@nixpkgs.nixlore.dev>
References: <45605@nixpkgs.nixlore.dev> <45605.rc212742286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45605#discussion_r213042174
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/vk-messenger/default.nix b/pkgs/applications/networking/instant-messengers/vk-messenger/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +, udev, libnotify }:
> +
> +stdenv.mkDerivation rec {
> +  name = "vk-messenger-3.9.0";
> +  src = {
> +    name = "${name}.deb";
> +    i686-linux = fetchurl {
> +      url = "https://desktop.userapi.com/get_last?platform=linux32&branch=master&packet=deb";

@dotlambda 
As of official urls
https://desktop.userapi.com/debian/pool/master/v/vk/
https://desktop.userapi.com/rpm/master/
https://desktop.userapi.com/linux64/master/

Only https://desktop.userapi.com/rpm/master/ keeps archives so I took that one. Unfortunately it doesn't ship arm version, so I dropped support for arm
