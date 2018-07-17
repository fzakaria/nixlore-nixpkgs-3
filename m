From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcv-rack: Init at 0.6.2b
Date: Tue, 17 Jul 2018 11:38:20 +0000
Message-ID: <42679.rc202988259@nixpkgs.nixlore.dev>
In-Reply-To: <42679.patch.6878c20af9d5@nixpkgs.nixlore.dev>
References: <42679@nixpkgs.nixlore.dev> <42679.patch.6878c20af9d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42679#discussion_r202988259
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vcv-rack/default.nix b/pkgs/applications/audio/vcv-rack/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +  buildFlags = "Rack";
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D -m755 -t $out/bin Rack
> +    cp -r res $out/
> +    cp LICENSE.txt LICENSE-dist.txt $out/

resources and the licenses should be in $out/share/rack
