From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] FIDO2 luks support
Date: Sun, 19 Jan 2020 16:58:43 +0000
Message-ID: <77826.rc368307734@nixpkgs.nixlore.dev>
In-Reply-To: <77826.rc367952089@nixpkgs.nixlore.dev>
References: <77826@nixpkgs.nixlore.dev> <77826.rc367952089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77826#discussion_r368307734
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/luks-file-systems.xml b/nixos/doc/manual/configuration/luks-file-systems.xml
> @@ -37,4 +37,37 @@ Enter passphrase for /dev/disk/by-uuid/3f6b0024-3a44-4fde-a43a-767b872abe5d: ***
> [...]
> +  <title>FIDO2</title>
> +
> +  <para>
> +   NixOS also supports unlocking your LUKS-Encrypted file system using a FIDO2 compatible token. In the following example, we will create a new FIDO2 credential
> +   and add it as a new key to our existing device <filename>/dev/sda2</filename>:
> +
> +   <screen>
> +# fido2luks credential $HOSTNAME

I agree that's "just the documentation", but we should try to be as correct as possible there because most of the users just copy-paste from the documentation. But as I said, I am fine with just using the `$HOSTNAME`.
