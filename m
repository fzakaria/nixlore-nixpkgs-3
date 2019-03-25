From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ps2client: init at 2018-10-18
Date: Mon, 25 Mar 2019 17:36:35 +0000
Message-ID: <52396.rc268768371@nixpkgs.nixlore.dev>
In-Reply-To: <52396.rc243750876@nixpkgs.nixlore.dev>
References: <52396@nixpkgs.nixlore.dev> <52396.rc243750876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52396#discussion_r268768371
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ps2client/default.nix b/pkgs/applications/networking/ps2client/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "ps2dev";
> +    repo  = "ps2client";
> +    rev = "92fcaf18aabf74daaed40bd50d428cce326a87c0";
> +    sha256 = "1rlmns44pxm6dkh6d3cz9sw8v7pvi53r7r5r3kgwdzkhixjj0cdg";
> +  };
> +

i don't think so. Useless include path doesn't affect build , patchPhase increases complexity and update of the derivation.
