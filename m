From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsel: 1.2.0 -> git-2016-09-02
Date: Tue, 20 Sep 2016 08:02:05 +0000
Message-ID: <18774.rc79554750@nixpkgs.nixlore.dev>
In-Reply-To: <18774.patch.4a4fd2747cb3@nixpkgs.nixlore.dev>
References: <18774@nixpkgs.nixlore.dev> <18774.patch.4a4fd2747cb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18774#discussion_r79554750
X-GitHub-Login: rasendubi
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

why?
