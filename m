From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gsignond: init at 1.0.7
Date: Mon, 15 Oct 2018 02:28:00 +0000
Message-ID: <43133.rc225024792@nixpkgs.nixlore.dev>
In-Reply-To: <43133.rc225016693@nixpkgs.nixlore.dev>
References: <43133@nixpkgs.nixlore.dev> <43133.rc225016693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43133#discussion_r225024792
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gsignond/plugins/oauth.nix b/pkgs/development/libraries/gsignond/plugins/oauth.nix
> @@ -0,0 +1,62 @@
> [...]
> +    json-glib
> +    libsoup
> +  ];
> +
> +  checkInputs = [ check ];
> +  doCheck = true;
> +
> +  checkPhase = ''

Weird, `meson test` should just run `ninja test` under the hood: https://github.com/mesonbuild/meson/blob/5715284177cbfdea7e1190d5b6652a2d9292ad2a/docs/markdown/Unit-tests.md#testing-tool
