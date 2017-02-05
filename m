From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config.pl, all-hardware.nix: Add support for Hyper-V
Date: Sun, 05 Feb 2017 09:24:31 +0000
Message-ID: <22455.rc99484948@nixpkgs.nixlore.dev>
In-Reply-To: <22455.rc99484813@nixpkgs.nixlore.dev>
References: <22455@nixpkgs.nixlore.dev> <22455.rc99484813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22455#discussion_r99484948
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -277,6 +274,12 @@ sub usbCheck {
>      push @imports, "<nixpkgs/nixos/modules/profiles/qemu-guest.nix>";
>  }
> 
> +# Also for Hyper-V.
> +if ($virt eq "microsoft" || $virt eq "kvm" || $virt eq "bochs") {

That was an editing error. Amended.
