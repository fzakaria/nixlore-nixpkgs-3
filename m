From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aflplusplus: init at 2.59c
Date: Tue, 21 Apr 2020 21:26:59 +0000
Message-ID: <76645.rc412503586@nixpkgs.nixlore.dev>
In-Reply-To: <76645.patch.fbc11b4f025d@nixpkgs.nixlore.dev>
References: <76645@nixpkgs.nixlore.dev> <76645.patch.fbc11b4f025d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76645#discussion_r412503586
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/aflplusplus/default.nix b/pkgs/tools/security/aflplusplus/default.nix
> @@ -0,0 +1,138 @@
> [...]
> +      # proper AFL_CC and AFL_CXX so we don't pick up the wrong one out
> +      # of $PATH.
> +      # first though we need to replace the afl-clang-fast++ symlink with
> +      # a real copy to prevent wrapProgram skipping the symlink and confusing
> +      # nix's cc wrapper
> +      rm $out/bin/afl-clang-fast++
> +      cp $out/bin/afl-clang-fast $out/bin/afl-clang-fast++
> +      for x in $out/bin/afl-clang-fast $out/bin/afl-clang-fast++; do

For 2.64c the wrapping doesn't seem to be needed anymore, as far as I've seen.

This issue resolves it: https://github.com/AFLplusplus/AFLplusplus/issues/316
