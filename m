From: "vidbina" <vidbina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] digitalbitbox: init at 2.2.2
Date: Fri, 02 Feb 2018 19:24:02 +0000
Message-ID: <33787.rc165736312@nixpkgs.nixlore.dev>
In-Reply-To: <33787.rc165385804@nixpkgs.nixlore.dev>
References: <33787@nixpkgs.nixlore.dev> <33787.rc165385804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33787#discussion_r165736312
X-GitHub-Login: vidbina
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

I copied this from the package's docs. I figured it's easier to maintain parity to the package's instructions in case things change in the future. Otherwise, the person updating this would have to translate that "printf | tee" bit with the added risk of human error.
