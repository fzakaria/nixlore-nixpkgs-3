From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forge: init at 1.0.4
Date: Mon, 21 Oct 2019 07:04:28 +0000
Message-ID: <71486.rc336862171@nixpkgs.nixlore.dev>
In-Reply-To: <71486.patch.5ac9eed00ca0@nixpkgs.nixlore.dev>
References: <71486@nixpkgs.nixlore.dev> <71486.patch.5ac9eed00ca0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71486#discussion_r336862171
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/forge/default.nix b/pkgs/development/libraries/forge/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +in stdenv.mkDerivation {
> +  pname = "forge";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "arrayfire";
> +    repo = "forge";
> +    rev = "650bf611de102a2cc0c32dba7646f8128f0300c8";

You should fetch the `v${version}` tag from upstream repo
