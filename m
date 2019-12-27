From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qpaeq: init at 13.0
Date: Fri, 27 Dec 2019 05:30:12 +0000
Message-ID: <76321.rc361584822@nixpkgs.nixlore.dev>
In-Reply-To: <76321.rc361584717@nixpkgs.nixlore.dev>
References: <76321@nixpkgs.nixlore.dev> <76321.rc361584717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76321#discussion_r361584822
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pulseaudio/qpaeq.nix b/pkgs/servers/pulseaudio/qpaeq.nix
> @@ -0,0 +1,51 @@
> [...]
> +  dontBuild = true;
> +  dontConfigure = true;
> +
> +  installPhase = ''
> +    install -D ./src/utils/qpaeq $out/bin/qpaeq
> +    mkdir -p $out/share/applications
> +    cp ${desktopItem}/share/applications/*.desktop $out/share/applications
> +    '';

When overriding `installPhase`, you should also provide `runHook preInstall` and `runHook postInstall`.
