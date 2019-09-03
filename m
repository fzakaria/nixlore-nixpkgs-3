From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnnl: init at 1.0.2
Date: Tue, 03 Sep 2019 18:54:34 +0000
Message-ID: <68014.rc320426467@nixpkgs.nixlore.dev>
In-Reply-To: <68014.rc320368047@nixpkgs.nixlore.dev>
References: <68014@nixpkgs.nixlore.dev> <68014.rc320368047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68014#discussion_r320426467
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mkldnn/default.nix b/pkgs/development/libraries/mkldnn/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  patches = [ ./bash-to-sh.patch ];
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  doCheck = true;
> +  checkPhase = "ctest";

I've been getting issues linking for the test phase. But it also seems to not hit my preCheck phase, so I'm not sure how to edit LD_LIBRARY_PATH
