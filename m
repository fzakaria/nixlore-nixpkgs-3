From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drawio: init at 10.8.0
Date: Tue, 09 Jul 2019 13:15:34 +0000
Message-ID: <64109.rc301579007@nixpkgs.nixlore.dev>
In-Reply-To: <64109.rc301330737@nixpkgs.nixlore.dev>
References: <64109@nixpkgs.nixlore.dev> <64109.rc301330737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64109#discussion_r301579007
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/drawio/default.nix b/pkgs/applications/graphics/drawio/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    # Update binary path
> +    substituteInPlace $out/share/applications/draw.io.desktop \
> +      --replace /opt/draw.io/draw.io $out/bin/draw.io
> +  '';
> +
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ stdenv.cc.cc systemd ]}

Adding `systemd.lib` to `runtimeDependencies` did the trick.
