From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Update my packages
Date: Mon, 03 Jun 2019 16:53:59 +0000
Message-ID: <62620.rc289940620@nixpkgs.nixlore.dev>
In-Reply-To: <62620.patch.2ba0909c16ac@nixpkgs.nixlore.dev>
References: <62620@nixpkgs.nixlore.dev> <62620.patch.2ba0909c16ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62620#discussion_r289940620
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datatable/default.nix b/pkgs/development/python-modules/datatable/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  propagatedBuildInputs = [ typesentry blessed ];
> +  buildInputs = [ llvm ];
> +  checkInputs = [ pytest ];
> +
> +  LLVM = llvm;
> +
> +  checkPhase = ''
> +    # py.test adds local datatable to path, which doesn't contain built native library.

@FRIdh any better way to do this?
