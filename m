From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyspark: 2.3.2 -> 2.4.0, fix version bounds
Date: Tue, 29 Jan 2019 23:04:52 +0000
Message-ID: <54898.rc252055527@nixpkgs.nixlore.dev>
In-Reply-To: <54898.patch.c0f82700ee25@nixpkgs.nixlore.dev>
References: <54898@nixpkgs.nixlore.dev> <54898.patch.c0f82700ee25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54898#discussion_r252055527
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyspark/default.nix b/pkgs/development/python-modules/pyspark/default.nix
> @@ -2,16 +2,19 @@
> [...]
>    };
>  
>    # pypandoc is broken with pandoc2, so we just lose docs.
>    postPatch = ''
>      sed -i "s/'pypandoc'//" setup.py
> +
> +    # Current release works fine with py4j 0.10.8.1
> +    substituteInPlace setup.py --replace py4j==0.10.7 py4j==0.10.8.1

Wouldn't it make sense to specify something like `py4j>=0.10.7,<0.11`?
