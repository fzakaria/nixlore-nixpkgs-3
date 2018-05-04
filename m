From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add udev rules for Ledger devices
Date: Fri, 04 May 2018 17:05:26 +0000
Message-ID: <39950.rc186146698@nixpkgs.nixlore.dev>
In-Reply-To: <39950.rc185957403@nixpkgs.nixlore.dev>
References: <39950@nixpkgs.nixlore.dev> <39950.rc185957403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39950#discussion_r186146698
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ledger-udev-rules/default.nix b/pkgs/os-specific/linux/ledger-udev-rules/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = "udev-rules";
> +    rev = "681cd1346f2dd5bc3ab19a7985caabbc97e1861b";
> +    sha256 = "0g9xb98mpv4rimqbcaqs3qcdqalf6v1h1wjcafgbx9vslz9x4a14";
> +  };
> +
> +  installPhase = ''
> +    mkdir --parents "$out/lib/udev/rules.d"
> +    cat add_udev_rules.sh | grep echo | sed "s_/etc_$out/lib_" | sed "s_hw1_ledger_" | sed 's_MODE=\\"0660\\",__' | sed 's_GROUP=\\"plugdev\\"_TAG+=\\"uaccess\\"_' > install.sh

I think the script is preferable – since upstream does not provide the rules file, we would need to convert the `add_udev_rules.sh` file with each update anyway.
