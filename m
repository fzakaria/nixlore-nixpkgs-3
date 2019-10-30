From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trezor-udev-rules: init at unstable-2019-07-17
Date: Wed, 30 Oct 2019 14:15:40 +0000
Message-ID: <72089.rc340639625@nixpkgs.nixlore.dev>
In-Reply-To: <72089.rc340637157@nixpkgs.nixlore.dev>
References: <72089@nixpkgs.nixlore.dev> <72089.rc340637157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72089#discussion_r340639625
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/trezor-udev-rules/default.nix b/pkgs/os-specific/linux/trezor-udev-rules/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "trezor-udev-rules";
> +  version = "unstable-2019-07-17";
> +
> +  udevRules = fetchurl {
> +    # let's pin the latest commit in the repo which touched the udev rules file
> +    url = "https://raw.githubusercontent.com/trezor/trezor-firmware/54d348228f1187f356f3ae7f1fcc618243108121/common/udev/51-trezor.rules";

Addressed in d124858efebc9b027f271d75cc32523dca84485a
