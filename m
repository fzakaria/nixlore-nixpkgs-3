From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tunnelblick-bin: init at 10.0.3
Date: Tue, 15 Dec 2026 21:21:15 +0000
Message-ID: <601064.rc4936992958@nixpkgs.nixlore.dev>
In-Reply-To: <601064.patch.5406e37d0b9b@nixpkgs.nixlore.dev>
References: <601064@nixpkgs.nixlore.dev> <601064.patch.5406e37d0b9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601064#discussion_r4936992958
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tunnelblick-bin/package.nix b/pkgs/by-name/tu/tunnelblick-bin/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  dontFixup = true;
> +
> +  postInstall = ''
> +    mkdir -p $out/Applications
> +    mv Tunnelblick.app $out/Applications/
> +    makeWrapper $out/Applications/Tunnelblick.app/Contents/MacOS/Tunnelblick $out/bin/tunnelblick
> +  '';
> +

You're missing `doCheck = true;`
