From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rgp: init at 1.7.0.29
Date: Wed, 01 Apr 2020 11:18:17 +0000
Message-ID: <79343.rc401539739@nixpkgs.nixlore.dev>
In-Reply-To: <79343.rc401007021@nixpkgs.nixlore.dev>
References: <79343@nixpkgs.nixlore.dev> <79343.rc401007021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79343#discussion_r401539739
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rgp/default.nix b/pkgs/development/tools/rgp/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    sha256 = "d7d4aa92231796a509dfcf92e9618cac98ae6572c12efd0871eb43afa4e8240a";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper autoPatchelfHook ];
> +
> +  buildInputs = deps;
> +
> +  rpath = lib.makeLibraryPath (deps ++ [ stdenv.cc.cc.lib ]);

Sorry, this was a leftover from trying to set the rpath, now this is done by `autoPatchelfHook`, so not needed anymore.
