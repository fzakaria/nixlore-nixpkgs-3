From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gImageReader: init at 3.2.99 [rdy]
Date: Tue, 18 Sep 2018 17:56:12 +0000
Message-ID: <46844.rc218533682@nixpkgs.nixlore.dev>
In-Reply-To: <46844.rc218521751@nixpkgs.nixlore.dev>
References: <46844@nixpkgs.nixlore.dev> <46844.rc218521751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46844#discussion_r218533682
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gImageReader/default.nix b/pkgs/applications/misc/gImageReader/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    owner= "manisandro";
> +    repo = "gImageReader";
> +    rev = "v${version}";
> +    sha256 = "19dbxq83j77lbvi10a8x0xxgw5hbsqyc852c196zzvmwk3km6pnc";
> +  };
> +  buildInputs = [
> +    pythonEnv
> +    cmake

I haven't seen ninja added anywhere with cmake. I don't mind adding it but I wonder if that wouldn't be better added in cmake directly (via some flag or an override cmake=cmakeNinja)
