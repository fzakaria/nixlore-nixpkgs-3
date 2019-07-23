From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scylladb: init at 3.0.5
Date: Tue, 23 Jul 2019 10:01:39 +0000
Message-ID: <61438.rc306233914@nixpkgs.nixlore.dev>
In-Reply-To: <61438.rc304322600@nixpkgs.nixlore.dev>
References: <61438@nixpkgs.nixlore.dev> <61438.rc304322600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61438#discussion_r306233914
X-GitHub-Login: workflow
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

Good question! For some reason, even though the `antlr` package provides libraries, these are currently at version `2.7.7` which is incompatible with `3.x`, and the existing `antlr3` package does not include any libraries.

Maybe I'm missing something though?
