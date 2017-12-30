From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Sat, 30 Dec 2017 04:24:47 +0000
Message-ID: <26805.rc159116592@nixpkgs.nixlore.dev>
In-Reply-To: <26805.patch.469fd8983276@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.patch.469fd8983276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r159116592
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -324,21 +396,106 @@ findInputs() {
> [...]
> -
> -        local pkgNext
> -        for pkgNext in $(< "$file"); do
> -            findInputs "$pkgNext" "$var" "${propagatedBuildInputsFiles[@]}"
> +    # The current package's host and target offset together
> +    # provide a <=-preserving homomorphism from the relative
> +    # offsets to current offset
> +    function mapOffset() {

Having a precise mathematical definition is good, but it would also be helpful to have a more accessible description. In particular, what does the function itself actually do? What are the arguments? What does it produce?
