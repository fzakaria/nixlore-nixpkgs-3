From: "jgertm" <jgertm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buck: init at v2017.05.31.01
Date: Thu, 08 Jun 2017 18:24:25 +0000
Message-ID: <26438.rc120963228@nixpkgs.nixlore.dev>
In-Reply-To: <26438.rc120818719@nixpkgs.nixlore.dev>
References: <26438@nixpkgs.nixlore.dev> <26438.rc120818719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26438#discussion_r120963228
X-GitHub-Login: jgertm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/buck/default.nix b/pkgs/development/tools/build-managers/buck/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    ./bin/buck build buck
> +  '';
> +
> +  installPhase = ''
> +    install -D -m755 buck-out/gen/programs/buck.pex $out/bin/buck
> +    wrapProgram $out/bin/buck \
> +      --prefix PYTHONPATH : $PYTHONPATH \
> +      --prefix PATH : "${stdenv.lib.makeBinPath [jre watchman]}"

`buck` is primarily used as a Java build tool, so I think it's okay to include JDK.
