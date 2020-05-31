From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspberrypi-eeprom: Init at 2020-10-05
Date: Sun, 31 May 2020 00:54:40 +0000
Message-ID: <88825.rc432899349@nixpkgs.nixlore.dev>
In-Reply-To: <88825.rc432876612@nixpkgs.nixlore.dev>
References: <88825@nixpkgs.nixlore.dev> <88825.rc432876612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88825#discussion_r432899349
X-GitHub-Login: samueldr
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

I see... this could get confusing fast.

I would recommend **not** putting that comment about USB boot, though possibly a comment stating that we are following the tip of master, which does not mean that the firmware files are unstable.

Though, at the current time, it seems using a tagged release is possible, and might be preferred still, if only to better communicate what is being used?

`v2020.05.28-137ad` is basically the tip, except for a small QOL change in the eeprom script.
