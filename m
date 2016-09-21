From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsel: 1.2.0 -> git-2016-09-02
Date: Wed, 21 Sep 2016 17:53:49 +0000
Message-ID: <18774.rc79893488@nixpkgs.nixlore.dev>
In-Reply-To: <18774.rc79554750@nixpkgs.nixlore.dev>
References: <18774@nixpkgs.nixlore.dev> <18774.rc79554750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18774#discussion_r79893488
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xsel/default.nix b/pkgs/tools/misc/xsel/default.nix
> @@ -1,13 +1,22 @@
> [...]
> +    sha256 = "04mrc8j0rr7iy1k6brfxnx26pmxm800gh4nqrxn6j2lz6vd5y9m5";
>    };
>  
> -  buildInputs = [xlibsWrapper];
> +  buildInputs = [ xlibsWrapper autoreconfHook ];
> +
> +  postUnpack = ''
> +    mv $sourceRoot/README{.md,}

@rasendubi Otherwise autoconf will complain about there being no `README` file, and then it'll fail. I suppose I could also just `touch README`, or maybe there's a flag to tell autoconf to shut up...
