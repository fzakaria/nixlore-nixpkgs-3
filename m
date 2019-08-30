From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uq: init at 2018-05-27
Date: Fri, 30 Aug 2019 15:57:36 +0000
Message-ID: <67380.rc319576564@nixpkgs.nixlore.dev>
In-Reply-To: <67380.rc319470074@nixpkgs.nixlore.dev>
References: <67380@nixpkgs.nixlore.dev> <67380.rc319470074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67380#discussion_r319576564
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uq/default.nix b/pkgs/misc/uq/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +, fetchFromGitHub
> +, rustPlatform
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "uq";
> +  version = "2018-05-27";
> +  name = "${pname}-unstable-${version}"

Thanks for noticing this. I've actually fixed this in [the last force push](https://github.com/NixOS/nixpkgs/compare/07d97876ad31084715d7cf0c4166898c13359295..ef7779b2537227140bb8d31ecda17254fcf707e6) right after [my previous comment](https://github.com/NixOS/nixpkgs/pull/67380#issuecomment-526649839) so I hope everything is find by now.
