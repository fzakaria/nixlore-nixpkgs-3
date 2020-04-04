From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM, test-driver: disable vmx cpu feature for guest vm
Date: Sat, 04 Apr 2020 12:27:34 +0000
Message-ID: <83920.rc403464525@nixpkgs.nixlore.dev>
In-Reply-To: <83920.patch.6adc1b5761da@nixpkgs.nixlore.dev>
References: <83920@nixpkgs.nixlore.dev> <83920.patch.6adc1b5761da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83920#discussion_r403464525
X-GitHub-Login: tfc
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

not sure if this is a problem, but this passes `-vmx` also on non-x86 platforms. Does that even work then?
