From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcv-rack: Init at 0.6.2b
Date: Tue, 17 Jul 2018 11:32:17 +0000
Message-ID: <42679.rc202986771@nixpkgs.nixlore.dev>
In-Reply-To: <42679.patch.6878c20af9d5@nixpkgs.nixlore.dev>
References: <42679@nixpkgs.nixlore.dev> <42679.patch.6878c20af9d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42679#discussion_r202986771
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vcv-rack/default.nix b/pkgs/applications/audio/vcv-rack/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +    install -D -m755 -t $out/bin Rack
> +    cp -r res $out/
> +    cp LICENSE.txt LICENSE-dist.txt $out/
> +
> +    # Override the default global resource file directory
> +    wrapProgram $out/bin/Rack --add-flags "-g $out"
> +
> +    runHook postInstall

These hooks should be called automatically
