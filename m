From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inav: init at 2.0.0-rc2; betaflight: 3.2.3 -> 3.4.0-rc4
Date: Sat, 26 May 2018 16:32:07 +0000
Message-ID: <40978.rc191053289@nixpkgs.nixlore.dev>
In-Reply-To: <40978.rc191049895@nixpkgs.nixlore.dev>
References: <40978@nixpkgs.nixlore.dev> <40978.rc191049895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40978#discussion_r191053289
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/stm32/betaflight/default.nix b/pkgs/development/misc/stm32/betaflight/default.nix
> @@ -21,8 +19,8 @@ in stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "betaflight";
>      repo = "betaflight";
> -    rev = "v${version}";
> -    sha256 = "0vbjyxfjxgpaiiwvj5bscrlfikzp3wnxpmc4sxcz5yw5mwb9g428";
> +    rev = "041362614bac4aaed4c0e4cc163a1ba99139dfdc";

It's because of the first line in `postPatch`; the short form of the revision is baked into the firmware images. If I use the tag, I will still need to store the commit id someplace, unless you know of a way to convert the tag to a commit id at build time, without pulling in any extra buildInputs. Is it cached someplace in the src derviation by the builder?

I'll add a note for now.
