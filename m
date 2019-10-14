From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make oa_ded link as well as openarena.
Date: Mon, 14 Oct 2019 21:03:32 +0000
Message-ID: <71122.rc334661825@nixpkgs.nixlore.dev>
In-Reply-To: <71122.patch.995fbac56f62@nixpkgs.nixlore.dev>
References: <71122@nixpkgs.nixlore.dev> <71122.patch.995fbac56f62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71122#discussion_r334661825
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openarena/default.nix b/pkgs/games/openarena/default.nix
> @@ -16,20 +16,21 @@ stdenv.mkDerivation {
>      gameDir = "$out/openarena-$version";
>      interpreter = "$(< \"$NIX_CC/nix-support/dynamic-linker\")";
>      libPath = stdenv.lib.makeLibraryPath [ SDL libglvnd libogg libvorbis curl openal ];
> +    arch = builtins.getAttr stdenv.hostPlatform.system {

Try `{...choices...}.${stdenv.hostPlatform.parsed.cpu}`
