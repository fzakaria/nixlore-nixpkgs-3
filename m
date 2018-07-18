From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcv-rack: Init at 0.6.2b
Date: Wed, 18 Jul 2018 17:19:42 +0000
Message-ID: <42679.rc203461914@nixpkgs.nixlore.dev>
In-Reply-To: <42679.rc202988259@nixpkgs.nixlore.dev>
References: <42679@nixpkgs.nixlore.dev> <42679.rc202988259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42679#discussion_r203461914
X-GitHub-Login: Moredread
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

Would be ` rack` or `Rack` be better?
