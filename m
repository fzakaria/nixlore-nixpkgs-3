From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aflplusplus: init at 2.59c
Date: Tue, 21 Apr 2020 21:44:37 +0000
Message-ID: <76645.rc412512990@nixpkgs.nixlore.dev>
In-Reply-To: <76645.rc412503586@nixpkgs.nixlore.dev>
References: <76645@nixpkgs.nixlore.dev> <76645.rc412503586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76645#discussion_r412512990
X-GitHub-Login: risicle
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

Oh that's cool.
