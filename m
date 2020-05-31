From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspberrypi-eeprom: Init at 2020-10-05
Date: Sun, 31 May 2020 00:43:00 +0000
Message-ID: <88825.rc432898852@nixpkgs.nixlore.dev>
In-Reply-To: <88825.rc432876612@nixpkgs.nixlore.dev>
References: <88825@nixpkgs.nixlore.dev> <88825.rc432876612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88825#discussion_r432898852
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/raspberrypi-eeprom/default.nix b/pkgs/os-specific/linux/raspberrypi-eeprom/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  version = "unstable-2020-05-15"; # USB boot on the beta channel
> +
> +  src = fetchFromGitHub {
> +    owner = "raspberrypi";
> +    repo = "rpi-eeprom";
> +    rev = "ad18a5b468f787ed37ab62e0a699dabeaa580e27";
> +    sha256 = "sha256-E+Fq7VO+gLbCVAawuYfYxBFGER6nelgR8EHwSnc37GQ=";
> +  };

the channels on the eeprom are a bit confusing
the latest version for each channel is all in a single git repo, at the same time, with slightly confusing names
i think the one in `critical` on master, is considered stable and safe for use by anybody
