From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayfx-unwrapped: fix build with libinput 1.32.0
Date: Tue, 15 Dec 2026 12:44:50 +0000
Message-ID: <601865.rc4929568806@nixpkgs.nixlore.dev>
In-Reply-To: <601865.patch.033d29719cf4@nixpkgs.nixlore.dev>
References: <601865@nixpkgs.nixlore.dev> <601865.patch.033d29719cf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601865#discussion_r4929568806
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215124450.2lMW_Gi71umvvlY9Z_T2Akd12Sc3_pZvauDh6OAFYS4@z>

> diff --git a/pkgs/by-name/sw/swayfx-unwrapped/package.nix b/pkgs/by-name/sw/swayfx-unwrapped/package.nix
> @@ -56,6 +57,13 @@ stdenv.mkDerivation (finalAttrs: {
>    separateDebugInfo = true;
>  
>    patches = [
> +    # remove once https://github.com/swaywm/sway/commit/1652c54b73f67df17b7b4ab0b0f7048204aa8104 lands in swayfx
> +    (fetchpatch2 {
> +      name = "swayfx-handle-LIBINPUT_CONFIG_SCROLL_CIRCULAR";
> +      url = "https://github.com/swaywm/sway/commit/1652c54b73f67df17b7b4ab0b0f7048204aa8104.diff";

This patch was obtained from the sway repository; please update it to be sourced from swayfx instead.
