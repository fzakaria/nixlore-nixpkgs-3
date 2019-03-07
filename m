From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marisa-python: fix build
Date: Thu, 07 Mar 2019 10:40:02 +0000
Message-ID: <57013.rc263325964@nixpkgs.nixlore.dev>
In-Reply-To: <57013.patch.77aa133122a6@nixpkgs.nixlore.dev>
References: <57013@nixpkgs.nixlore.dev> <57013.patch.77aa133122a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57013#discussion_r263325964
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/marisa/default.nix b/pkgs/development/python-modules/marisa/default.nix
> @@ -7,12 +7,14 @@ buildPythonPackage rec {
> [...]
> -    rev   = "59e410597981475bae94d9d9eb252c1d9790dc2f";
> -    sha256 = "0z4bf55np08q3cbi6gvj3cpw3zp8kf2d0jq6k74pjk066m7rapbb";
> +    rev   = "8dba9850b89d7828ebf33b8ab84df2b54d31260b";
> +    sha256 = "0pkp9fggk53lxlicfwrskgx33qplc4v6njbavlnz4x4z63zd4933";
>    };
>  
>    nativeBuildInputs = [ swig marisa ];
>    buildinputs = [ marisa ];

There is a typo in here: `buildInputs` and then the `NIX_CFLAGS_LINK` line should be no longer necessary.
