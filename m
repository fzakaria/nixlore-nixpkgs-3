From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terminus: 1.0.0-alpha.42 -> 1.0.106
Date: Tue, 14 Apr 2020 15:17:13 +0000
Message-ID: <85212.rc408219996@nixpkgs.nixlore.dev>
In-Reply-To: <85212.rc408138404@nixpkgs.nixlore.dev>
References: <85212@nixpkgs.nixlore.dev> <85212.rc408138404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85212#discussion_r408219996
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

Totally understandable if you don't want to spend more time on a package you don't use anymore. I believe you could just leave this open for its new maintainer
