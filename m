From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_fwupd:_1.3.7_=E2=86=92_1.3.8?=
Date: Fri, 14 Feb 2020 10:43:38 +0000
Message-ID: <80101.rc379363958@nixpkgs.nixlore.dev>
In-Reply-To: <80101.patch.a6f12202d0ed@nixpkgs.nixlore.dev>
References: <80101@nixpkgs.nixlore.dev> <80101.patch.a6f12202d0ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80101#discussion_r379363958
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/default.nix b/pkgs/os-specific/linux/firmware/fwupd/default.nix
> @@ -162,6 +163,12 @@ stdenv.mkDerivation rec {
>        # needs a different set of modules than po/make-images
>        inherit installedTestsPython;
>      })
> +
> +    # Find the correct lds and crt name when specifying -Defi_ldsdir
> +    (fetchpatch {
> +      url = "https://github.com/fwupd/fwupd/commit/52cda3db9ca9ab4faf99310edf29df926a713b5c.patch";
> +      sha256 = "sha256-JtRsMJ5/Twsq5GcYrt6BYU1UGu88jvF9PtpX9Vs6UkM=";

This hash seems problematic (for me and borg, at least)-- replacing with traditional hash (I got `0hsj79dzamys7ryz33iwxwd58kb1h7gaw637whm0nkvzkqq6rm16`) fixed the issue.

-----

Otherwise, LGTM :).
