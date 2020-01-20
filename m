From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] FIDO2 luks support
Date: Mon, 20 Jan 2020 12:24:13 +0000
Message-ID: <77826.rc368520770@nixpkgs.nixlore.dev>
In-Reply-To: <77826.patch.b02d4793234b@nixpkgs.nixlore.dev>
References: <77826@nixpkgs.nixlore.dev> <77826.patch.b02d4793234b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77826#discussion_r368520770
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/luks-file-systems.xml b/nixos/doc/manual/configuration/luks-file-systems.xml
> @@ -37,4 +37,38 @@ Enter passphrase for /dev/disk/by-uuid/3f6b0024-3a44-4fde-a43a-767b872abe5d: ***
> [...]
> +
> +  <para>
> +   NixOS also supports unlocking your LUKS-Encrypted file system using a FIDO2 compatible token. In the following example, we will create a new FIDO2 credential
> +   and add it as a new key to our existing device <filename>/dev/sda2</filename>:
> +
> +   <screen>
> +# export FIDO2_LABEL="/dev/sda2 @ $HOSTNAME"
> +# fido2luks credential $FIDO2_LABEL

Either remove spaces from the line above or use `fido2luks credential "$FIDO2_LABEL"` here.
