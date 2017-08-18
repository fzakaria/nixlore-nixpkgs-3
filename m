From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpy: init at 1.7.7
Date: Fri, 18 Aug 2017 19:01:32 +0000
Message-ID: <28172.rc134032856@nixpkgs.nixlore.dev>
In-Reply-To: <28172.patch.b76acc95222e@nixpkgs.nixlore.dev>
References: <28172@nixpkgs.nixlore.dev> <28172.patch.b76acc95222e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28172#discussion_r134032856
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpy/default.nix b/pkgs/development/python-modules/gpy/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  # running tests produces "ImportError: cannot import name 'linalg_cython'"
> +  # even though Cython has run
> +  checkPhase = "nosetests -d";
> +  doCheck = false;
> +
> +  buildInputs = [ nose cython matplotlib ];

could you move `nose` to `checkInputs`
