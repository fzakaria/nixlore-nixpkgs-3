From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python: merge expressions of interpreters
Date: Mon, 31 Dec 2018 13:28:46 +0000
Message-ID: <53123.rc244584773@nixpkgs.nixlore.dev>
In-Reply-To: <53123.patch.d91b496eac0f@nixpkgs.nixlore.dev>
References: <53123@nixpkgs.nixlore.dev> <53123.patch.d91b496eac0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53123#discussion_r244584773
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +      suffix = "";
> +    };
> +    sha256 = "1fzi9d2gibh0wzwidyckzbywsxcsbckgsl05ryxlifxia77fhgyq";
> +    inherit (darwin) CF configd;
> +    inherit passthruFun;
> +  };
> +
> +#   pypy27 = callPackage ./pypy {

pypy 2.7 and 3 are nearly identical so they can also be merged in a single expression
