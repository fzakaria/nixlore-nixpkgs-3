From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roon-server: init at 100600401
Date: Tue, 25 Jun 2019 13:45:08 +0000
Message-ID: <63551.rc297195781@nixpkgs.nixlore.dev>
In-Reply-To: <63551.rc297050691@nixpkgs.nixlore.dev>
References: <63551@nixpkgs.nixlore.dev> <63551.rc297050691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63551#discussion_r297195781
X-GitHub-Login: JohnAZoidberg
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

You need to add the libraries it can't find as `buildInput`s. In this case for `libasound` you need the package `alsaLib`.
