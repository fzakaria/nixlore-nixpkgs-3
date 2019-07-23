From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scylladb: init at 3.0.5
Date: Tue, 23 Jul 2019 10:47:14 +0000
Message-ID: <61438.rc306251757@nixpkgs.nixlore.dev>
In-Reply-To: <61438.rc304322600@nixpkgs.nixlore.dev>
References: <61438@nixpkgs.nixlore.dev> <61438.rc304322600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61438#discussion_r306251757
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libantlr3cpp/default.nix b/pkgs/development/libraries/libantlr3cpp/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/include
> +    cp runtime/Cpp/include/* $out/include/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "C++ runtime libraries of ANTLR v3";

Oh I see... If I had to guess and if I trusted my memory on the issue (which I definitely do not :smile:) I would wonder if when`antlr3` was packaged for nixpkgs back in 2016 maybe the c++ support in `antlr3` wasn't that good so it was just skipped... :man_shrugging:

Maybe we should just amend the existing package?
