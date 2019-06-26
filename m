From: "Steell" <Steell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roon-server: init at 100600401
Date: Wed, 26 Jun 2019 17:32:10 +0000
Message-ID: <63551.rc297784323@nixpkgs.nixlore.dev>
In-Reply-To: <63551.rc297050691@nixpkgs.nixlore.dev>
References: <63551@nixpkgs.nixlore.dev> <63551.rc297050691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63551#discussion_r297784323
X-GitHub-Login: Steell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/roon-server/default.nix b/pkgs/servers/roon-server/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    ln -sf $out/opt/RoonMono/bin/mono-sgen $out/opt/RoonMono/bin/RoonServer
> +    ln -sf $out/opt/RoonMono/bin/mono-sgen $out/opt/RoonMono/bin/RoonAppliance
> +    ln -sf $out/opt/RoonMono/bin/mono-sgen $out/opt/RoonMono/bin/RAATServer
> +
> +    runHook postInstall
> +  '';
> +
> +  preFixup = ''

Nothing immediately jumps out. https://gist.github.com/Steell/024335a7c9ff175e704d1eade46a1c12
