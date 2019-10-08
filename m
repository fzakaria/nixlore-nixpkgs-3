From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] criterion: init at 2.3.3
Date: Tue, 08 Oct 2019 23:52:15 +0000
Message-ID: <70403.rc332781291@nixpkgs.nixlore.dev>
In-Reply-To: <70403.patch.b76e290d8038@nixpkgs.nixlore.dev>
References: <70403@nixpkgs.nixlore.dev> <70403.patch.b76e290d8038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70403#discussion_r332781291
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boxfort/default.nix b/pkgs/development/libraries/boxfort/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = "BoxFort";
> +    rev = "926bd4ce968592dbbba97ec1bb9aeca3edf29b0d";
> +    sha256 = "0mzy4f8qij6ckn5578y3l4rni2470pdkjy5xww7ak99l1kh3p3v6";
> +  };
> +
> +  enableParallelBuilding = true;
> +
> +  nativeBuildInputs = [ cmake pkgconfig gettext libcsptr dyncall nanomsg ];

Are all of these `nativeBuildInputs`? For example I have doubts that `libcsptr` is a `nativeBuildInput`. Please refer to the [manual](https://nixos.org/nixpkgs/manual/#ssec-stdenv-dependencies) for further information.
