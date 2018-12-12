From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] aarch64: ZHF for aarch64 (1/??)
Date: Wed, 12 Dec 2018 19:44:37 +0000
Message-ID: <51813.rc241159831@nixpkgs.nixlore.dev>
In-Reply-To: <51813.rc240147381@nixpkgs.nixlore.dev>
References: <51813@nixpkgs.nixlore.dev> <51813.rc240147381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51813#discussion_r241159831
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/beignet/default.nix b/pkgs/development/libraries/beignet/default.nix
> @@ -107,5 +107,7 @@ stdenv.mkDerivation rec {
>      license = licenses.lgpl21Plus;
>      maintainers = with maintainers; [ artuuge zimbatm ];
>      platforms = platforms.linux;
> +    # Requires libdrm_intel
> +    badPlatforms = [ "aarch64-linux" ];

AFAIK this is the last remaining open "issue" about this PR. Anything required to change about the use of `badPlatforms`? Any better way to semantically say "x86-based platforms only" while still allowing to say "and linux" or "and either linux or darwin"?
