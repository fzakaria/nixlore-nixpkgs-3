From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cached-nix-shell: init at 0.1.2
Date: Thu, 19 Mar 2020 23:43:17 +0000
Message-ID: <81919.rc395379011@nixpkgs.nixlore.dev>
In-Reply-To: <81919.patch.821527fae8f4@nixpkgs.nixlore.dev>
References: <81919@nixpkgs.nixlore.dev> <81919.patch.821527fae8f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81919#discussion_r395379011
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/cached-nix-shell/default.nix b/pkgs/tools/nix/cached-nix-shell/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  postInstall = ''
> +    mkdir -p $out/lib $out/share/cached-nix-shell $out/share/man/man1 $out/var/empty
> +    cp target/release/build/cached-nix-shell-*/out/trace-nix.so $out/lib
> +    cp rcfile.sh $out/share/cached-nix-shell/rcfile.sh
> +    cp cached-nix-shell.1 $out/share/man/man1
> +  '';
> +
> +  CNS_IN_NIX_BUILD = "1";

What does it do? Please add an explanation as a comment (all non-obvious things should be commented).
