From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.jsbeautifier: 1.8.9 -> 1.9.1
Date: Wed, 03 Apr 2019 20:54:01 +0000
Message-ID: <58632.rc271928135@nixpkgs.nixlore.dev>
In-Reply-To: <58632.rc271021279@nixpkgs.nixlore.dev>
References: <58632@nixpkgs.nixlore.dev> <58632.rc271021279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58632#discussion_r271928135
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jsbeautifier/default.nix b/pkgs/development/python-modules/jsbeautifier/default.nix
> @@ -1,18 +1,27 @@
> [...]
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "7d02baa9b0459bf9c5407c1b99ad5566de04a3b664b18a58ac64f52832034204";
> +    sha256 = "0q8ld072dkccssagjxyvc9633fb6ynflvz70924phgp3zxmim960";
>    };
>  
> +  patches = [(fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/beautify-web/js-beautify/pull/1654.diff";

If I force push that PR, GitHub won't guarantee the commit will exist either. I prefer copying the patch locally and link to the PR in a comment above the patch.
