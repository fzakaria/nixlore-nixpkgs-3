From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimic: init at 1.2.0.2
Date: Mon, 13 Aug 2018 18:27:54 +0000
Message-ID: <44961.rc209711624@nixpkgs.nixlore.dev>
In-Reply-To: <44961.patch.69e96f65ed8a@nixpkgs.nixlore.dev>
References: <44961@nixpkgs.nixlore.dev> <44961.patch.69e96f65ed8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44961#discussion_r209711624
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mimic/default.nix b/pkgs/applications/audio/mimic/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, pulseaudioSupport ? true, libpulseaudio }:
> +
> +stdenv.mkDerivation rec {
> +  name = "mimic-${version}";
> +  version = "1.2.0.2";
> +
> +  src = fetchFromGitHub {
> +    rev = "${version}";

`rev = "${version}"` -> `rev = version`
