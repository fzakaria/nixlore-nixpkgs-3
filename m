From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Clarifications to NixOS installation steps
Date: Thu, 22 Aug 2019 23:19:50 +0000
Message-ID: <67261.rc316922580@nixpkgs.nixlore.dev>
In-Reply-To: <67261.patch.5994cbe1123d@nixpkgs.nixlore.dev>
References: <67261@nixpkgs.nixlore.dev> <67261.patch.5994cbe1123d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67261#discussion_r316922580
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
> @@ -7,11 +7,11 @@
> [...]
> -   NixOS can be installed on BIOS or UEFI systems. The procedure for a UEFI
> -   installation is by and large the same as a BIOS installation. The
> -   differences are mentioned in the steps that follow.
> -  </para>
> +  <para>NixOS can be installed on systems using UEFI or MBR bios. The procedure for a UEFI
> +   installation is by and large the same as a MBR installation. The differences are mentioned in the
> +   steps that follow. If you are installing in a virtual machine check which type of BIOS it is
> +   being used to be able to decide whether you can do an UEFI or a MBR installation. VMWare for

"check which type of BIOS it is being used" → "check which type of firmware is used"

Phrasing of *it is being used* changed to *is used*, and using the term *firmware* as this is what both VMware and VirtualBox call the option. Using *BIOS* here is bound to be confusing with Legacy BIOS boot mode.
