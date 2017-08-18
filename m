From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpy: init at 1.7.7
Date: Fri, 18 Aug 2017 22:37:38 +0000
Message-ID: <28172.rc134068136@nixpkgs.nixlore.dev>
In-Reply-To: <28172.rc134032856@nixpkgs.nixlore.dev>
References: <28172@nixpkgs.nixlore.dev> <28172.rc134032856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28172#discussion_r134068136
X-GitHub-Login: bcdarwin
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

Done; I've also moved `matplotlib` to `propagatedBuildInputs` as it's both required for tests and by some `gpy` modules.
