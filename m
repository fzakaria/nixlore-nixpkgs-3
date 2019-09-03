From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnnl: init at 1.0.2
Date: Tue, 03 Sep 2019 18:52:10 +0000
Message-ID: <68014.rc320425502@nixpkgs.nixlore.dev>
In-Reply-To: <68014.rc320368047@nixpkgs.nixlore.dev>
References: <68014@nixpkgs.nixlore.dev> <68014.rc320368047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68014#discussion_r320425502
X-GitHub-Login: alexarice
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

Ah thanks, this'll likely fix the issues as well, I'll run it locally to make sure
