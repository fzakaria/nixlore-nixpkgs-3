From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv/{cargo,ninja,cmake,make}: support jobservers
Date: Thu, 24 Dec 2026 12:08:38 +0000
Message-ID: <594615.rc5046008513@nixpkgs.nixlore.dev>
In-Reply-To: <594615.patch.b074dacae537@nixpkgs.nixlore.dev>
References: <594615@nixpkgs.nixlore.dev> <594615.patch.b074dacae537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594615#discussion_r5046008513
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/setup-hook.sh b/pkgs/by-name/me/meson/setup-hook.sh
> @@ -75,7 +75,12 @@ mesonCheckPhase() {
> [...]
>      fi
>  
> -    TERM=dumb ninja -j"$buildCores" $ninjaFlags "${ninjaFlagsArray[@]}" meson-test-prereq
> +    # -j will disable jobserver mode, so do not pass it if we are in a jobserver mode.
> +    if inJobserver; then
> +      TERM=dumb ninja $ninjaFlags "${ninjaFlagsArray[@]}" meson-test-prereq
> +    else
> +      TERM=dumb ninja -j"$buildCores" $ninjaFlags "${ninjaFlagsArray[@]}" meson-test-prereq

I miss the case enableParallelBuilding set to false?
