From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests: add initrd-network-ssh test
Date: Mon, 18 Sep 2017 13:25:17 +0000
Message-ID: <29528.rc139420453@nixpkgs.nixlore.dev>
In-Reply-To: <29528.r63349003@nixpkgs.nixlore.dev>
References: <29528@nixpkgs.nixlore.dev> <29528.r63349003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29528#discussion_r139420453
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/dropbear.nix b/nixos/tests/dropbear.nix
> @@ -0,0 +1,76 @@
> [...]
> +    dropbearkey -t rsa -f $dbPriv -s 4096 | sed -n 2p > $dbPub
> +    ssh-keygen -q -t rsa -b 4096 -N "" -f client
> +    mv client $sshPriv
> +    mv client.pub $sshPub
> +  '';
> +
> +in {
> +  name = "dropbear";

Technically, this is not testing the dropbear service but ssh support in the initrd. Why not name it initrd-ssh or initrd-network-ssh as initrd-network also exists?
