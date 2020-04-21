From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aflplusplus: init at 2.59c
Date: Tue, 21 Apr 2020 21:47:38 +0000
Message-ID: <76645.rc412514603@nixpkgs.nixlore.dev>
In-Reply-To: <76645.rc412504951@nixpkgs.nixlore.dev>
References: <76645@nixpkgs.nixlore.dev> <76645.rc412504951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76645#discussion_r412514603
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/aflplusplus/default.nix b/pkgs/tools/security/aflplusplus/default.nix
> @@ -0,0 +1,138 @@
> [...]
> +      cp $out/bin/afl-clang-fast $out/bin/afl-clang-fast++
> +      for x in $out/bin/afl-clang-fast $out/bin/afl-clang-fast++; do
> +        wrapProgram $x \
> +          --set-default AFL_PATH "$out/lib/afl" \
> +          --run 'export AFL_CC=''${AFL_CC:-${clang}/bin/clang} AFL_CXX=''${AFL_CXX:-${clang}/bin/clang++}'
> +      done
> +      # do similar for afl-gcc and afl-gcc-fast
> +      for x in $out/bin/afl-gcc $out/bin/afl-gcc-fast; do

I think I wouldn't have added it if I didn't find it necessary - perhaps it's not needed for 2.64 though?
