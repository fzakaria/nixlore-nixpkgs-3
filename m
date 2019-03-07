From: "vanzef" <vanzef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marisa-python: fix build
Date: Thu, 07 Mar 2019 11:24:08 +0000
Message-ID: <57013.rc263340795@nixpkgs.nixlore.dev>
In-Reply-To: <57013.rc263325964@nixpkgs.nixlore.dev>
References: <57013@nixpkgs.nixlore.dev> <57013.rc263325964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57013#discussion_r263340795
X-GitHub-Login: vanzef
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

You're right, `NIX_CFLAGS_COMPILE` isn't necessary either. Strange it was working with the typo until recently.
