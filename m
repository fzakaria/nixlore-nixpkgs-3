From: "taktoa" <taktoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] souper: init at 2017-01-05
Date: Tue, 07 Feb 2017 03:56:21 +0000
Message-ID: <22468.rc99741103@nixpkgs.nixlore.dev>
In-Reply-To: <22468.rc99580716@nixpkgs.nixlore.dev>
References: <22468@nixpkgs.nixlore.dev> <22468.rc99580716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22468#discussion_r99741103
X-GitHub-Login: taktoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/souper/default.nix b/pkgs/development/compilers/souper/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +      cp -v ./clang-souper $out/bin/
> +      wrapProgram "$out/bin/souper" \
> +          --add-flags "-z3-path=\"${z3_opt}/bin/z3\""
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A superoptimizer for LLVM IR";
> +    homepage    = "https://github.com/google/souper";

URL literals complicate parsing for very little benefit (see [this issue](https://github.com/NixOS/nix/issues/1017) for more details), so I wouldn't be surprised if they were deprecated in the future.
