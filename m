From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: trezor: 0.10.2 -> 0.11.1
Date: Wed, 23 Jan 2019 13:10:10 +0000
Message-ID: <52741.rc250187209@nixpkgs.nixlore.dev>
In-Reply-To: <52741.rc250051090@nixpkgs.nixlore.dev>
References: <52741@nixpkgs.nixlore.dev> <52741.rc250051090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52741#discussion_r250187209
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trezor/default.nix b/pkgs/development/python-modules/trezor/default.nix
> @@ -1,27 +1,51 @@
> [...]
>  
> -  # There are no actual tests: "ImportError: No module named tests"
> -  doCheck = false;
> +  propagatedBuildInputs = [ typing-extensions protobuf hidapi ecdsa mnemonic requests pyblake2 click construct libusb1 rlp ];
> +
> +  # build requires UTF-8 locale
> +  LANG = "en_US.UTF-8";
> +  LOCALE_ARCHIVE = "${glibcLocales}/lib/locale/locale-archive";

Couple of them:

1) we add a lot of features into Trezor and these are not accessible if a user has an older version of python-trezor leading to frustration
2) I assume NixPkgs Electrum maintainers don't backport security patches individually, but rather the whole package is being updated to the newest stable release. This release might already be depending on the new python-trezor package, using the new API, etc. so it makes sense to upgrade the whole package for python-trezor too.
