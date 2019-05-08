From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Avoid collisions between essential packages
Date: Wed, 08 May 2019 12:16:06 +0000
Message-ID: <61138.rc282039343@nixpkgs.nixlore.dev>
In-Reply-To: <61138.rc282033427@nixpkgs.nixlore.dev>
References: <61138@nixpkgs.nixlore.dev> <61138.rc282033427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61138#discussion_r282039343
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/procps-ng/default.nix b/pkgs/os-specific/linux/procps-ng/default.nix
> @@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
>    meta = {
>      homepage = https://gitlab.com/procps-ng/procps;
>      description = "Utilities that give information about processes using the /proc filesystem";
> -    priority = 10; # less than coreutils, which also provides "kill" and "uptime"
> +    priority = 9; # less than coreutils, which also provides "kill" and "uptime"

Prior to fce294caab31427f901a8723cee68dc91577f493 coreutils had the higher priority.
Currently they have the same value hence the collisions, this should restore the original order.
