From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] adom: Rewrite derivation, add ascii-only variant
Date: Thu, 16 May 2019 09:07:29 +0000
Message-ID: <61543.rc284609391@nixpkgs.nixlore.dev>
In-Reply-To: <61543.patch.985c5b2dd810@nixpkgs.nixlore.dev>
References: <61543@nixpkgs.nixlore.dev> <61543.patch.985c5b2dd810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61543#discussion_r284609391
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/adom/default.nix b/pkgs/games/adom/default.nix
> @@ -1,59 +1,81 @@
> [...]
> +
> +    unpackPhase = ''
> +      tar xzf $src
> +      cd adom
> +    '';
> +
> +    installPhase = ''
> +      mkdir -p $out/share/adom $out/bin

```suggestion
      runHook preInstall
      mkdir -p $out/share/adom $out/bin
```
