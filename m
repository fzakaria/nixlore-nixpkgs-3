From: "pajlada" <pajlada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatterino2: init at unstable-2019-05-11
Date: Tue, 07 May 2019 09:24:52 +0000
Message-ID: <60747.rc281545770@nixpkgs.nixlore.dev>
In-Reply-To: <60747.rc281352422@nixpkgs.nixlore.dev>
References: <60747@nixpkgs.nixlore.dev> <60747.rc281352422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60747#discussion_r281545770
X-GitHub-Login: pajlada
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

Fixed upstream in the relevant branch, `make install` now installs all relevant stuff to /usr/local (modifiable with `qmake PREFIX=/usr`)
