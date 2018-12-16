From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fluidsynth 1
Date: Sun, 16 Dec 2018 19:47:58 +0000
Message-ID: <52361.rc241993346@nixpkgs.nixlore.dev>
In-Reply-To: <52361.patch.6bdcc10767dd@nixpkgs.nixlore.dev>
References: <52361@nixpkgs.nixlore.dev> <52361.patch.6bdcc10767dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52361#discussion_r241993346
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/fluidsynth/default.nix b/pkgs/applications/audio/fluidsynth/default.nix
> @@ -1,17 +1,32 @@
> [...]
> +  };
> +in
> +
> +with versionMap.${version};
> +
>  stdenv.mkDerivation  rec {
> -  name = "fluidsynth-${version}";
> -  version = "2.0.1";

Actually, it would be good to leave the fluidsynth 2.x derivation unchanged, thus avoiding a mass-rebuild. You'd just need to add the version line back as `version = fluidsynthVersion;`.
