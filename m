From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] zfs: refactor - adding new option for support of new native encryption format
Date: Wed, 07 Feb 2018 11:04:32 +0000
Message-ID: <34559.rc166584755@nixpkgs.nixlore.dev>
In-Reply-To: <34559.patch.8985505f836c@nixpkgs.nixlore.dev>
References: <34559@nixpkgs.nixlore.dev> <34559.patch.8985505f836c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34559#discussion_r166584755
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -160,19 +162,43 @@ in {
> [...]
> +    rev = "4c46b99d24a6e71b3c72462c11cb051d0930ad60";
> +    sha256 = "011lcp2x44jgfzqqk2gjmyii1v7rxcprggv20prxa3c552drsx3c";
> +    isUnstable = true;
> +
> +    extraPatches = [
> +      # Mic92's patch updated for current zfs master
> +      (fetchpatch {
> +        url = "https://raw.githubusercontent.com/sjau/nix-expressions/master/customPatches/nixos-zfs-2018-02-02.patch";

I will refactor this into my branch.
