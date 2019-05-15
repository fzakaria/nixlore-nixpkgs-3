From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] [WIP] vscodium: init at 1.33.1
Date: Wed, 15 May 2019 20:12:21 +0000
Message-ID: <60423.rc284431070@nixpkgs.nixlore.dev>
In-Reply-To: <60423.patch.c549f3c89d51@nixpkgs.nixlore.dev>
References: <60423@nixpkgs.nixlore.dev> <60423.patch.c549f3c89d51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60423#discussion_r284431070
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  sha256 = {
> +    "i686-linux" = "0n2k134yx0zirddi5xig4zihn73s8xiga11pwk90f01wp1i0hygg";
> +    "x86_64-linux" = "0ljijcqfyrfck5imldis3hx9d9iacnspgnm58kvlziam8y0imwzv";
> +    "x86_64-darwin" = "00fg106rggsbng90k1jjp1c6nmnwni5s0fgmbz6k45shfa3iqamc";
> +  }.${system};
> +in
> +  callPackage ./generic.nix (args // rec {

If I'm remember correctly, the right-hand side overrides the left if the same keys are present on both so for a proper package override this should be `rec { ... } // (args or { })`.
