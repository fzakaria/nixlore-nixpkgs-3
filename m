From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdirsyncerStable: init at 0.16.7
Date: Fri, 05 Apr 2019 11:42:06 +0000
Message-ID: <59010.rc272550723@nixpkgs.nixlore.dev>
In-Reply-To: <59010.r223227656@nixpkgs.nixlore.dev>
References: <59010@nixpkgs.nixlore.dev> <59010.r223227656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59010#discussion_r272550723
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vdirsyncerStable/default.nix b/pkgs/tools/misc/vdirsyncerStable/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    atomicwrites
> +    milksnake
> +    shippai
> +  ];
> +
> +  buildInputs = with python3Packages; [ setuptools_scm ];
> +
> +  checkInputs = with python3Packages; [ hypothesis pytest pytest-localserver pytest-subtesthack ] ++ [ glibcLocales ];

```suggestion
  checkInputs = with python3Packages; [ hypothesis pytest pytest-localserver pytest-subtesthack ];
```
