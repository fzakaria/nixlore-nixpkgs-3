From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add amber
Date: Sat, 04 May 2019 00:48:11 +0000
Message-ID: <60679.rc280962413@nixpkgs.nixlore.dev>
In-Reply-To: <60679.patch.152c051ac06f@nixpkgs.nixlore.dev>
References: <60679@nixpkgs.nixlore.dev> <60679.patch.152c051ac06f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60679#discussion_r280962413
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/amber/default.nix b/pkgs/tools/text/amber/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0jwrkd6qhxj2mqsfmhk687k15f7gf36gjyxnynj0yh8db2db6mjc";
> +  };
> +
> +  cargoSha256 = "0iv8zvglwaihcc89dk9kkhchbj1g3v8wq8jcbrgcbclcsyymmplc";
> +
> +  buildInputs = (stdenv.lib.optional stdenv.isDarwin Security);

nitpick, the parens aren't necessary here
```suggestion
  buildInputs = stdenv.lib.optional stdenv.isDarwin Security;
```
