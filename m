From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcc.libbpf-tools: init at 0.37.0
Date: Mon, 09 Feb 2026 04:05:43 +0000
Message-ID: <488231.rc2780485397@nixpkgs.nixlore.dev>
In-Reply-To: <488231.patch.22ecb9260250@nixpkgs.nixlore.dev>
References: <488231@nixpkgs.nixlore.dev> <488231.patch.22ecb9260250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488231#discussion_r2780485397
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260209040543.msVn_s-b2PXQnmjM-th5JDOCccyyQ3FbTA3BbwH1sEc@z>

> diff --git a/pkgs/by-name/bc/bcc/package.nix b/pkgs/by-name/bc/bcc/package.nix
> @@ -126,8 +166,12 @@ python3Packages.buildPythonApplication rec {
>      "man"
>    ];
>  
> -  passthru.tests = {
> -    bpf = nixosTests.bpf;
> +  passthru = {
> +    tests = {
> +      bpf = nixosTests.bpf;

(should a test be added to check the bcc tool is linked properly and in useable state?)
