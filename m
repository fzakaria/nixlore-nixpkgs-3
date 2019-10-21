From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clfft: init at 2.12.2
Date: Mon, 21 Oct 2019 09:18:08 +0000
Message-ID: <71494.rc336913098@nixpkgs.nixlore.dev>
In-Reply-To: <71494.patch.5feacc97108f@nixpkgs.nixlore.dev>
References: <71494@nixpkgs.nixlore.dev> <71494.patch.5feacc97108f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71494#discussion_r336913098
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/clfft/default.nix b/pkgs/development/libraries/clfft/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +in stdenv.mkDerivation {
> +  pname = "clfft";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "clMathLibraries";
> +    repo = "clFFT";
> +    rev = "refs/tags/v${version}";

Just `rev = "v${version}";` also works
