From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] orca-c: init at git-2020-02-12
Date: Mon, 04 May 2020 13:38:22 +0000
Message-ID: <81547.rc419442268@nixpkgs.nixlore.dev>
In-Reply-To: <81547.rc419420682@nixpkgs.nixlore.dev>
References: <81547@nixpkgs.nixlore.dev> <81547.rc419420682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81547#discussion_r419442268
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/orca-c/default.nix b/pkgs/applications/audio/orca-c/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install build/orca $out/bin/orca
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Orca is an esoteric programming language designed to quickly create procedural sequencers.";
> +    homepage = "https://github.com/hundredrabbits/Orca-c";

I think that's only the homepage for the "official" electron/JS implementation. The C implementation does not get linked from there.
