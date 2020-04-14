From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM, test-driver: disable vmx cpu feature for guest vm
Date: Tue, 14 Apr 2020 03:33:07 +0000
Message-ID: <83920.rc407845961@nixpkgs.nixlore.dev>
In-Reply-To: <83920.rc403464525@nixpkgs.nixlore.dev>
References: <83920@nixpkgs.nixlore.dev> <83920.rc403464525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83920#discussion_r407845961
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -74,7 +74,7 @@ let
>        throw "Non-EFI boot methods are only supported on i686 / x86_64"
>      else ''
>        def assemble_qemu_flags():
> -          flags = "-cpu host"
> +          flags = "-cpu host,-vmx"

Have to check that one, thanks!
