From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fselect: init at 0.6.7
Date: Mon, 11 Nov 2019 09:28:50 +0000
Message-ID: <73206.rc344621791@nixpkgs.nixlore.dev>
In-Reply-To: <73206.patch.1eced9226339@nixpkgs.nixlore.dev>
References: <73206@nixpkgs.nixlore.dev> <73206.patch.1eced9226339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73206#discussion_r344621791
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fselect/default.nix b/pkgs/tools/misc/fselect/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jhspetersson";
> +    repo = "fselect";
> +    rev = version;
> +    sha256 = "0pg3ahx8rmzr585qa4vphd1vxcm1r3sx5iyi8ghg5nn6sibqy0z4";
> +  };
> +
> +  cargoSha256 = "0pg3ahx8rmzr585qa4vphd1vxcm1r3sx5iyi8ghg5nn6sibqy0z4";

I am getting the following error:
```
hash mismatch in fixed-output derivation '/nix/store/i134jl3wpki01y5vncjzlf2ajplzi0hz-fselect-0.6.7-vendor':
  wanted: sha256:0pg3ahx8rmzr585qa4vphd1vxcm1r3sx5iyi8ghg5nn6sibqy0z4
  got:    sha256:0yf3xkxxlb9252r869wbiv3b3kpz4p5gp556sic63bp0acig6a76
```
