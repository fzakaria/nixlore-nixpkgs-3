From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspberrypi-eeprom: Init at 2020-10-05
Date: Sat, 30 May 2020 18:29:49 +0000
Message-ID: <88825.rc432876612@nixpkgs.nixlore.dev>
In-Reply-To: <88825.patch.cdabe1007c89@nixpkgs.nixlore.dev>
References: <88825@nixpkgs.nixlore.dev> <88825.patch.cdabe1007c89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88825#discussion_r432876612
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

I believe we should follow the stable (critical?) channel by default, but most likely we also want to provide a trivial-to-use way to use beta; I'm not sure if it's common to provide an attribute to the derivation like `betaChannel` and change the source on that attribute.

Though, we should follow the stable channel, that is for sure, we can't have a beta update slip on user's systems if they don't want it.
