From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ring-daemon: init at 2017-07-11
Date: Wed, 12 Jul 2017 21:58:47 +0000
Message-ID: <27311.rc127083319@nixpkgs.nixlore.dev>
In-Reply-To: <27311.rc127052691@nixpkgs.nixlore.dev>
References: <27311@nixpkgs.nixlore.dev> <27311.rc127052691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27311#discussion_r127083319
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ring-daemon/default.nix b/pkgs/applications/networking/instant-messengers/ring-daemon/default.nix
> @@ -0,0 +1,149 @@
> [...]
> +    url = https://gitlab.savoirfairelinux.com/ring/ring-daemon.git;
> +    rev = "006b8dc7be08fe9beb68709af71004e7bc1ceb5c";
> +    sha256 = "0ih9g0rismrhx6nqcy3jqfbcs166grg0shnfmrnmykl9h0xy8z47";
> +  };
> +
> +  patchdir = "${src}/contrib/src";
> +
> +  restbed = import ./restbed.nix {

For clarification: it prevents someone from overriding `restbed` in `ring-daemon.override{}`. It also prevents `restbed.overide{}` since `restbed` is used without `callPackage`.
