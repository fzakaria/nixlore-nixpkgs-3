From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unityhub: init at 2.2.2
Date: Tue, 30 Jul 2019 23:02:21 +0000
Message-ID: <65391.rc308979496@nixpkgs.nixlore.dev>
In-Reply-To: <65391@nixpkgs.nixlore.dev>
References: <65391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65391#discussion_r308979496
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtinfo/default.nix b/pkgs/development/libraries/libtinfo/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  installPhase = ''
> +    ls -al
> +    mkdir -p $out/lib
> +    cp lib/x86_64-linux-gnu/* $out/lib
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "low-level terminfo library for terminal handling";

No homepage?
I think this is part of ncurses, right? Can we build this from the ncurses derivation?
