From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terminus: 1.0.0-alpha.42 -> 1.0.106
Date: Tue, 14 Apr 2020 13:32:22 +0000
Message-ID: <85212.rc408138404@nixpkgs.nixlore.dev>
In-Reply-To: <85212.patch.98bd624a7343@nixpkgs.nixlore.dev>
References: <85212@nixpkgs.nixlore.dev> <85212.patch.98bd624a7343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85212#discussion_r408138404
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/terminus/default.nix b/pkgs/applications/misc/terminus/default.nix
> @@ -28,16 +88,22 @@ stdenv.mkDerivation rec {
> [...]
> +
> +    patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} \
> +        "$out/opt/Terminus/terminus"
> +
> +    wrapProgram $out/bin/terminus \
> +        "''${gappsWrapperArgs[@]}" \
> +        --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/" \
> +        --prefix LD_LIBRARY_PATH : ${libPath}

this really shouldn't be done at all (we should use rpath like before).
Have you tried using `autoPatchelfHook`? It patches things automatically and will check if a dependency that is needed is missing in `buildInputs`.
