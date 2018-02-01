From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] digitalbitbox: init at 2.2.2
Date: Thu, 01 Feb 2018 15:14:50 +0000
Message-ID: <33787.rc165385804@nixpkgs.nixlore.dev>
In-Reply-To: <33787.patch.bcba3752f365@nixpkgs.nixlore.dev>
References: <33787@nixpkgs.nixlore.dev> <33787.patch.bcba3752f365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33787#discussion_r165385804
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/digitalbitbox/default.nix b/pkgs/applications/misc/digitalbitbox/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +    cp src/libbtc/.libs/*.so* $out/lib
> +    cp src/libbtc/src/secp256k1/.libs/*.so* $out/lib
> +    cp src/hidapi/libusb/.libs/*.so* $out/lib
> +    cp src/univalue/.libs/*.so* $out/lib
> +    rm -rf $PWD
> +
> +    mkdir -p "$out/etc/udev/rules.d"
> +    printf "SUBSYSTEM==\"usb\", TAG+=\"uaccess\", TAG+=\"udev-acl\", SYMLINK+=\"dbb%%n\", ATTRS{idVendor}==\"03eb\", ATTRS{idProduct}==\"2402\"\n" | tee $out/etc/udev/rules.d/51-hid-digitalbitbox.rules > /dev/null && printf "KERNEL==\"hidraw*\", SUBSYSTEM==\"hidraw\", ATTRS{idVendor}==\"03eb\", ATTRS{idProduct}==\"2402\", TAG+=\"uaccess\", TAG+=\"udev-acl\", SYMLINK+=\"dbbf%%n\"\n" | tee $out/etc/udev/rules.d/52-hid-digitalbitbox.rules > /dev/null

Why `| tee file > /dev/null` instead of directly `> file`?

Also put these 2 printf's on separate lines, the `&&` doesn't seem needed. And you can use single quotes (`'`) to not need the `%%` and `\"`
