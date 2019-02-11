From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl-sdr: Move udev rules
Date: Mon, 11 Feb 2019 21:15:53 +0000
Message-ID: <55576.rc255695785@nixpkgs.nixlore.dev>
In-Reply-To: <55576.patch.6860ed0ee468@nixpkgs.nixlore.dev>
References: <55576@nixpkgs.nixlore.dev> <55576.patch.6860ed0ee468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55576#discussion_r255695785
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/rtl-sdr/default.nix b/pkgs/applications/radio/rtl-sdr/default.nix
> @@ -19,8 +19,7 @@ stdenv.mkDerivation rec {
>    #   rules manually.
>    # * Propagate libusb-1.0 dependency in pkg-config file.
>    postInstall = stdenv.lib.optionalString stdenv.isLinux ''
> -    mkdir -p "$out/etc/udev/rules.d/"
> -    cp ../rtl-sdr.rules "$out/etc/udev/rules.d/99-rtl-sdr.rules"
> +    install -Dm=644 ../rtl-sdr.rules $out/lib/udev/rules.d/99-rtl-sdr.rules

According to the documentation both locations `etc/udev/rules.d` and `lib/udev/rules.d` should be valid.
