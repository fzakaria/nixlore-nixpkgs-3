From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] saldl: init at 40
Date: Fri, 17 Jan 2020 17:56:41 +0000
Message-ID: <77851.rc368062208@nixpkgs.nixlore.dev>
In-Reply-To: <77851.patch.531eb30f6bbb@nixpkgs.nixlore.dev>
References: <77851@nixpkgs.nixlore.dev> <77851.patch.531eb30f6bbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77851#discussion_r368062208
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/saldl/default.nix b/pkgs/tools/networking/saldl/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    docbook_xsl
> +    libxml2
> +    libxslt
> +  ];
> +
> +  buildInputs = [ curl libevent ];
> +
> +  wafConfigureFlags = [ "--saldl-version ${version} --no-werror" ];

These should be grouped as one item per argument.
