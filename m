From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Handbrake build on Darwin by turning off GUI support
Date: Fri, 19 Jul 2019 15:16:13 +0000
Message-ID: <63643.rc305403831@nixpkgs.nixlore.dev>
In-Reply-To: <63643@nixpkgs.nixlore.dev>
References: <63643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63643#discussion_r305403831
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cairo/default.nix b/pkgs/development/libraries/cairo/default.nix
> @@ -66,6 +67,7 @@ in stdenv.mkDerivation rec {
>      "--enable-quartz-font"
>      "--enable-quartz-image"
>      "--enable-ft"
> +    "--enable-xlib=no"

This should not have an effect! It also shouldn't override x11Support
