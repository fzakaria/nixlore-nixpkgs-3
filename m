From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatterino2: init at unstable-2019-05-11
Date: Mon, 06 May 2019 20:44:11 +0000
Message-ID: <60747.rc281352422@nixpkgs.nixlore.dev>
In-Reply-To: <60747.r234189920@nixpkgs.nixlore.dev>
References: <60747@nixpkgs.nixlore.dev> <60747.r234189920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60747#discussion_r281352422
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/chatterino2/default.nix b/pkgs/applications/networking/irc/chatterino2/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1vdln1wfdd1s1prb9iab5spyfv34jvq7p8cwc3313izhbq5c2r05";
> +    fetchSubmodules = true;
> +  };
> +  nativeBuildInputs = [ qmake pkgconfig ];
> +  buildInputs = [ qtbase qtsvg qtmultimedia boost openssl ];
> +  installPhase = ''

Does the `.pro` file included not take care of installing the binary automatically? If not I'd suggest that might be worth a PR upstream...
