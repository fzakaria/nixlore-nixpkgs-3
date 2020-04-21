From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aflplusplus: init at 2.59c
Date: Tue, 21 Apr 2020 21:28:04 +0000
Message-ID: <76645.rc412504174@nixpkgs.nixlore.dev>
In-Reply-To: <76645.patch.fbc11b4f025d@nixpkgs.nixlore.dev>
References: <76645@nixpkgs.nixlore.dev> <76645.patch.fbc11b4f025d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76645#discussion_r412504174
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/aflplusplus/default.nix b/pkgs/tools/security/aflplusplus/default.nix
> @@ -0,0 +1,138 @@
> [...]
> +      # Wrap afl-clang-fast(++) with a *different* AFL_PATH, because it
> +      # has totally different semantics in that case(?) - and also set a
> +      # proper AFL_CC and AFL_CXX so we don't pick up the wrong one out
> +      # of $PATH.
> +      # first though we need to replace the afl-clang-fast++ symlink with
> +      # a real copy to prevent wrapProgram skipping the symlink and confusing
> +      # nix's cc wrapper
> +      rm $out/bin/afl-clang-fast++

And consequently, if there's no need for wrapping anymore, there's no need for this hack either.

https://github.com/AFLplusplus/AFLplusplus/pull/318, I made a PR to AFLplusplus to fail instead of silently starting CC in that case as well :)
