From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drake-factual: init at 1.0.3
Date: Tue, 28 Nov 2017 13:27:28 +0000
Message-ID: <32121.rc153490411@nixpkgs.nixlore.dev>
In-Reply-To: <32121.patch.ae30f28fc57e@nixpkgs.nixlore.dev>
References: <32121@nixpkgs.nixlore.dev> <32121.patch.ae30f28fc57e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32121#discussion_r153490411
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/drake-factual/default.nix b/pkgs/development/tools/build-managers/drake-factual/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    repo = pname;
> +    owner = "Factual";
> +    rev = version;
> +    sha256 = "0sm8ghw9x7ba05q6c2gx1my46xigw0a0djjdlrqni2jj3pf0v27w";
> +  };
> +
> +  buildInputs = [ leiningen ];
> +  propagatedBuildInputs = [ jdk which ];

`propagatedBuildInputs` is not the right way of specifying run-time dependencies. Use `makeWrapper` as described in https://nixos.org/nixpkgs/manual/#sec-language-java
