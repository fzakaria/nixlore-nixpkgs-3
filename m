From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Mindforger-1.48
Date: Tue, 20 Nov 2018 18:51:50 +0000
Message-ID: <50851.rc235126916@nixpkgs.nixlore.dev>
In-Reply-To: <50851.patch.6aacd9c08e46@nixpkgs.nixlore.dev>
References: <50851@nixpkgs.nixlore.dev> <50851.patch.6aacd9c08e46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50851#discussion_r235126916
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/mindforger/default.nix b/pkgs/applications/editors/mindforger/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ qmake ccache  ] ;
> +  buildInputs = [ qtbase qtwebkit ] ;
> +
> +  doCheck = true;
> +
> +  patches = [ ./build.patch ] ;

You should submit that patch upstream too.
Also I think you could do the same thing with `substituteInPlace file.pro --replace "/usr" $out` from your default.nix (saves storing a patch along with it) ? I'll test locally.
