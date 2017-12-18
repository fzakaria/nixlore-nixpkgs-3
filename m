From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Tidy up the Coq package sets
Date: Mon, 18 Dec 2017 16:45:30 +0000
Message-ID: <32737.rc157537749@nixpkgs.nixlore.dev>
In-Reply-To: <32737.rc157442603@nixpkgs.nixlore.dev>
References: <32737@nixpkgs.nixlore.dev> <32737.rc157442603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32737#discussion_r157537749
X-GitHub-Login: jwiegley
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

I think it should only be propagated if users of that library also (almost always) need to require import from mathcomp. Otherwise, they could specify mathcomp in their own dependencies list, right?
