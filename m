From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Tidy up the Coq package sets
Date: Mon, 18 Dec 2017 10:06:59 +0000
Message-ID: <32737.rc157442603@nixpkgs.nixlore.dev>
In-Reply-To: <32737.patch.5642f4ac6fad@nixpkgs.nixlore.dev>
References: <32737@nixpkgs.nixlore.dev> <32737.patch.5642f4ac6fad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32737#discussion_r157442603
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/coq.xml b/doc/languages-frameworks/coq.xml
> @@ -11,31 +11,53 @@
> [...]
> +    owner = "math-comp";
> +    repo = "multinomials";
> +    rev = version;
> +    sha256 = "1qmbxp1h81cy3imh627pznmng0kvv37k4hrwi2faa101s6bcx55m";
> +  };
> 
>    buildInputs = [ coq ];
> +  propagatedBuildInputs = [ mathcomp ];

Some Coq packages also propagate Coq. Should the rule be not to propagate it? In this case, we should probably update the packages which do not respect this rule.

And how important is it to propagate math-comp? Should Coq package dependencies be always propagated? There are also examples where it is not the case.
