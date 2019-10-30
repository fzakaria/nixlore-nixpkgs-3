From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trezor-udev-rules: init at unstable-2019-07-17
Date: Wed, 30 Oct 2019 14:11:49 +0000
Message-ID: <72089.rc340637157@nixpkgs.nixlore.dev>
In-Reply-To: <72089.patch.d124858efebc@nixpkgs.nixlore.dev>
References: <72089@nixpkgs.nixlore.dev> <72089.patch.d124858efebc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72089#discussion_r340637157
X-GitHub-Login: 1000101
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

Just a minor comment - there is a newer version (whitespace fix) of this file https://raw.githubusercontent.com/trezor/trezor-firmware/0ee0ade761211047ed30e0dc851e60a8a323c876/common/udev/51-trezor.rules
