From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonvpn-cli: fix missing runtime dependancies
Date: Tue, 17 Sep 2019 11:18:46 +0000
Message-ID: <68956.rc325111733@nixpkgs.nixlore.dev>
In-Reply-To: <68956.patch.f924dc9f9917@nixpkgs.nixlore.dev>
References: <68956@nixpkgs.nixlore.dev> <68956.patch.f924dc9f9917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68956#discussion_r325111733
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonvpn-cli/default.nix b/pkgs/applications/networking/protonvpn-cli/default.nix
> @@ -28,12 +28,9 @@ in stdenv.mkDerivation rec {
>          "  echo \"Connecting...\"" \
>          "  sed -ri 's@${expectedUpdateResolvPath}@${actualUpdateResolvePath}@g' \"\$openvpn_config\"; echo \"Connecting...\""
>      cp protonvpn-cli.sh "$out/bin/protonvpn-cli"
> -    ln -s "$out/bin/protonvpn-cli" "$out/bin/pvpn"
> -  '';
> -
> -  postInstallPhase = ''

this didn't work because `postInstallPhase` isn't a phase in stdenv, and we've overidden the default `installPhase`. so that means it doesn't have `runHook preInstall` which runs it.
