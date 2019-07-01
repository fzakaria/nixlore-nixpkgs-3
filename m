From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roon-server: init at 100600401
Date: Mon, 01 Jul 2019 10:09:51 +0000
Message-ID: <63551.rc298972332@nixpkgs.nixlore.dev>
In-Reply-To: <63551.rc297050691@nixpkgs.nixlore.dev>
References: <63551@nixpkgs.nixlore.dev> <63551.rc297050691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63551#discussion_r298972332
X-GitHub-Login: peterhoeg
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

If the autopatcher doesn't cut it, it's perfectly fine to patchelf it yourself.
