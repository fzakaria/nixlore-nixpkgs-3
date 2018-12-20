From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/release-combined: adds aarch64-linux as supported
Date: Thu, 20 Dec 2018 15:27:01 +0000
Message-ID: <52534.rc243311780@nixpkgs.nixlore.dev>
In-Reply-To: <52534.patch.42e7e39cd3f3@nixpkgs.nixlore.dev>
References: <52534@nixpkgs.nixlore.dev> <52534.patch.42e7e39cd3f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52534#discussion_r243311780
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
> @@ -63,24 +65,24 @@ in rec {
> [...]
> +        (except ["aarch64-linux"] nixos.tests.installer.swraid)
> +        (except ["aarch64-linux"] nixos.tests.installer.btrfsSimple)
> +        (except ["aarch64-linux"] nixos.tests.installer.btrfsSubvols)
> +        (except ["aarch64-linux"] nixos.tests.installer.btrfsSubvolDefault)
> +        (except ["aarch64-linux"] nixos.tests.boot.biosCdrom)
> +        #(except ["aarch64-linux"] nixos.tests.boot.biosUsb) # disabled due to issue #15690
> +        (except ["aarch64-linux"] nixos.tests.boot.uefiCdrom)
> +        (except ["aarch64-linux"] nixos.tests.boot.uefiUsb)

:/ bummer to see all these excepted. What's the scoop?
