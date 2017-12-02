From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Support fetching docker images from V2 registries
Date: Sat, 02 Dec 2017 14:56:45 +0000
Message-ID: <32248.rc154498099@nixpkgs.nixlore.dev>
In-Reply-To: <32248.rc154491889@nixpkgs.nixlore.dev>
References: <32248@nixpkgs.nixlore.dev> <32248.rc154491889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32248#discussion_r154498099
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -103952,8 +103952,8 @@ self: {
>       }:
>       mkDerivation {
>         pname = "hocker";
> -       version = "1.0.0";
> -       sha256 = "16indvxpf2zzdkb7hp09zfnn1zkjwc1pcg2560x2vj7x4akh25mv";
> +      version = "1.0.2";

Thank you for pointing that out, I had a late night oopsie and forgot to include an override that fixes this issue. I also need to take the temporary override I put in place in the test's `machine.nix`.

I also see the `hackage-packages.nix` has been updated so I'll drop this hunk.
