From: "Tiebe" <Tiebe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitfocus-companion: more customisation over LD_LIBRARY_PATH
Date: Thu, 17 Dec 2026 13:55:41 +0000
Message-ID: <601630.rc4963234554@nixpkgs.nixlore.dev>
In-Reply-To: <601630.patch.4e618e4e8bb1@nixpkgs.nixlore.dev>
References: <601630@nixpkgs.nixlore.dev> <601630.patch.4e618e4e8bb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601630#discussion_r4963234554
X-GitHub-Login: Tiebe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217135541.PtmGHpa8IPeV_0CwlVaQiODgqZza3ar0qDqzrIScQOs@z>

> diff --git a/pkgs/by-name/bi/bitfocus-companion/package.nix b/pkgs/by-name/bi/bitfocus-companion/package.nix
> @@ -12,6 +12,11 @@
>    electron,
>    makeWrapper,
>    nix-update-script,
> +
> +  moduleLibraries ? [

Can we maybe rename this to extraModuleLibraries, with a default empty list? I feel like the user shouldn't have to know/redefine that bitfocus-companion needs udev and libusb1 when adding a library.

EDIT: could even still be named moduleLibraries, but just with an empty list as default
