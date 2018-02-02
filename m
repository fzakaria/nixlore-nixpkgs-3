From: "vidbina" <vidbina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] digitalbitbox: init at 2.2.2
Date: Fri, 02 Feb 2018 19:22:03 +0000
Message-ID: <33787.rc165735835@nixpkgs.nixlore.dev>
In-Reply-To: <33787.rc165383741@nixpkgs.nixlore.dev>
References: <33787@nixpkgs.nixlore.dev> <33787.rc165383741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33787#discussion_r165735835
X-GitHub-Login: vidbina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/digitalbitbox/default.nix b/pkgs/applications/misc/digitalbitbox/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +    make install
> +
> +    mkdir -p "$out/bin" "$out/lib"
> +    cp src/libbtc/.libs/*.so* $out/lib
> +    cp src/libbtc/src/secp256k1/.libs/*.so* $out/lib
> +    cp src/hidapi/libusb/.libs/*.so* $out/lib
> +    cp src/univalue/.libs/*.so* $out/lib
> +    rm -rf $PWD

Not removing $PWD results to a forbidden reference error. I once found this as a temporary fix on a nixpkgs issue/pr thread.
