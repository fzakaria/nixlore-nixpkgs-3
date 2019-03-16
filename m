From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jcal: init at 0.4.1
Date: Sat, 16 Mar 2019 19:46:58 +0000
Message-ID: <57760.rc266212930@nixpkgs.nixlore.dev>
In-Reply-To: <57760.patch.c3e17e7d764c@nixpkgs.nixlore.dev>
References: <57760@nixpkgs.nixlore.dev> <57760.patch.c3e17e7d764c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57760#discussion_r266212930
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jcal/default.nix b/pkgs/development/libraries/jcal/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "fzerorubigd";
> +    repo = "jcal";
> +    rev = "v${version}";
> +    sha256 = "0m3g3rf0ycv2dsfn9y2472fa3r0yla8pfqk6gq00nrscsc3pp4zf";
> +  };
> +
> +  buildInputs = [ autoreconfHook readline ];

Again my bad, `autoreconfHook` should be in `nativeBuildInputs`. `readline` should stay in `buildInputs` though.
