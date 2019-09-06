From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bayescan: init at 2.1
Date: Fri, 06 Sep 2019 18:03:13 +0000
Message-ID: <68191.rc321848724@nixpkgs.nixlore.dev>
In-Reply-To: <68191.patch.41011fb49961@nixpkgs.nixlore.dev>
References: <68191@nixpkgs.nixlore.dev> <68191.patch.41011fb49961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68191#discussion_r321848724
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/bayescan/default.nix b/pkgs/applications/science/biology/bayescan/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    mkdir -p $out/share/doc/bayescan
> +    cp bayescan_${version} $out/bin
> +    cp -r ../*pdf ../input_examples ../"R functions" $out/share/doc/bayescan
> +  '';
> +
> +  meta = {
> +    description = "Detecting natural selection from population-based genetic data";
> +    license     = "GPL2";

This should be one of the license attrsets specified in https://github.com/NixOS/nixpkgs/blob/master/lib/licenses.nix - see https://nixos.org/nixpkgs/manual/#sec-meta-license
