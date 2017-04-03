From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add BAP to nixpkgs
Date: Mon, 03 Apr 2017 07:29:56 +0000
Message-ID: <24586.rc109353588@nixpkgs.nixlore.dev>
In-Reply-To: <24586.patch.d022b4419cc2@nixpkgs.nixlore.dev>
References: <24586@nixpkgs.nixlore.dev> <24586.patch.d022b4419cc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24586#discussion_r109353588
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bap/default.nix b/pkgs/development/python-modules/bap/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  name = "bap";
> +  version = "1.1.0";
> +  src = fetchFromGitHub {
> +    owner = "BinaryAnalysisPlatform";
> +    repo = "bap-python";
> +    rev = "v${version}";
> +    sha256 = "0wd46ksxscgb2dci69sbndzxs6drq5cahraqq42cdk114hkrsxs3";
> +  };

please add a `doCheck = False; # no tests` since we explicitly disable tests for python
