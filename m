From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Cross compilation fixes [april 2020]
Date: Mon, 06 Apr 2020 20:36:54 +0000
Message-ID: <84415.rc404372371@nixpkgs.nixlore.dev>
In-Reply-To: <84415.rc404194605@nixpkgs.nixlore.dev>
References: <84415@nixpkgs.nixlore.dev> <84415.rc404194605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84415#discussion_r404372371
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
> @@ -20,14 +24,26 @@ stdenv.mkDerivation rec {
> [...]
> +    mkdir -p .cargo
> +    cat >> .cargo/config <<'EOF'
> +    [target."${toRustTarget stdenv.buildPlatform}"]
> +    "linker" = "${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}cc"
> +    [target."${toRustTarget stdenv.hostPlatform}"]
> +    "linker" = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc"
> +    EOF
> +  '';

Yeah a better solution would be nice.
