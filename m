From: "evenbrenden" <evenbrenden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simple-viewer-gl: init at 3.1.7
Date: Sat, 28 Mar 2020 11:49:53 +0000
Message-ID: <82273.rc399653454@nixpkgs.nixlore.dev>
In-Reply-To: <82273.patch.81972fc701a4@nixpkgs.nixlore.dev>
References: <82273@nixpkgs.nixlore.dev> <82273.patch.81972fc701a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82273#discussion_r399653454
X-GitHub-Login: evenbrenden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/simple-viewer-gl/default.nix b/pkgs/applications/graphics/simple-viewer-gl/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    install -D -m0644 -t $out/share/doc/ config.example README.md Copying.txt
> +    install -D -m0644 -t $out/share/applications/ sviewgl.desktop
> +    install -D -m0644 -t $out/share/icons/ res/Icon-1024.png
> +    popd >/dev/null
> +    runHook postInstall
> +  '';
> +
> +  meta = with stdenv.lib; {

Could you add yourself as a maintainer?
