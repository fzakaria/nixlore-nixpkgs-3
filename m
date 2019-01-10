From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: trezor: 0.10.2 -> 0.11.1
Date: Thu, 10 Jan 2019 13:13:28 +0000
Message-ID: <52741.rc246752734@nixpkgs.nixlore.dev>
In-Reply-To: <52741.patch.bdb81a8d2933@nixpkgs.nixlore.dev>
References: <52741@nixpkgs.nixlore.dev> <52741.patch.bdb81a8d2933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52741#discussion_r246752734
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trezor/default.nix b/pkgs/development/python-modules/trezor/default.nix
> @@ -1,19 +1,33 @@
> [...]
>    };
>  
> -  propagatedBuildInputs = [ protobuf hidapi ecdsa mnemonic requests pyblake2 click libusb1 rlp ];
> +  propagatedBuildInputs = [ typing-extensions protobuf hidapi ecdsa mnemonic requests pyblake2 click construct libusb1 rlp ];
> +
> +  # build requires UTF-8 locale
> +  LANG="en_US.UTF-8";
> +  LOCALE_ARCHIVE="${glibcLocales}/lib/locale/locale-archive";

It should suffice to add `glibcLocales` to `nativeBuildInputs`.
