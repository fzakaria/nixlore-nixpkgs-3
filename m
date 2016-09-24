From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add libnabo and libpointmatcher
Date: Sat, 24 Sep 2016 12:58:08 +0000
Message-ID: <18837.rc80360373@nixpkgs.nixlore.dev>
In-Reply-To: <18837.patch.295efa10624e@nixpkgs.nixlore.dev>
References: <18837@nixpkgs.nixlore.dev> <18837.patch.295efa10624e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18837#discussion_r80360373
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnabo/default.nix b/pkgs/development/libraries/libnabo/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +stdenv.mkDerivation rec {
> +  version = "1.0.6";
> +  name = "libnabo-${version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "ethz-asl";
> +    repo = "libnabo";
> +    rev = "2df86e0ecdd712e9d0fdd9f268610156263a88f1";

Tags are also valid `rev`s, so you can do `rev = version` here.
