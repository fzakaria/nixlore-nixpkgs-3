From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Avoid collisions between essential packages
Date: Wed, 08 May 2019 12:30:35 +0000
Message-ID: <61138.rc282044238@nixpkgs.nixlore.dev>
In-Reply-To: <61138.rc282033427@nixpkgs.nixlore.dev>
References: <61138@nixpkgs.nixlore.dev> <61138.rc282033427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61138#discussion_r282044238
X-GitHub-Login: grahamc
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

Yeah, I don't have a good grasp on the actual relationship of the numbers. Does a lower priority number correspond to procps-ng installing overtop of coreutils? ie, a system with coreutils and procps-ng will get procps-ng's kill and uptime?
