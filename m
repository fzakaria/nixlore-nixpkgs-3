From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jamulus: init at 3.5.3
Date: Sun, 17 May 2020 20:14:13 +0000
Message-ID: <87914.rc426300127@nixpkgs.nixlore.dev>
In-Reply-To: <87914.rc426266039@nixpkgs.nixlore.dev>
References: <87914@nixpkgs.nixlore.dev> <87914.rc426266039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87914#discussion_r426300127
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jamulus/default.nix b/pkgs/applications/audio/jamulus/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  buildPhase = ''
> +    make clean
> +    make
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin

Right, people can do `jamulus.overrideAttrs (attrs: { postInstall = ''foo''; })` and without `runHook`, they would need to override the whole `installPhase`.
