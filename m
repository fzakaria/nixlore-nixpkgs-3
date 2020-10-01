From: "scalavision" <scalavision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kent: init at 394
Date: Thu, 01 Oct 2020 17:47:28 +0000
Message-ID: <81550.rc498416361@nixpkgs.nixlore.dev>
In-Reply-To: <81550.rc494038221@nixpkgs.nixlore.dev>
References: <81550@nixpkgs.nixlore.dev> <81550.rc494038221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81550#discussion_r498416361
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/kent/default.nix b/pkgs/applications/science/biology/kent/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    cp $NIX_BUILD_TOP/lib/jkOwnLib.a $out/lib
> +    cp $NIX_BUILD_TOP/lib/jkweb.a $out/lib
> +    cp $NIX_BUILD_TOP/bin/x86_64/* $out/bin
> +  ''; 
> +
> +  meta = with stdenv.lib; {
> +    description = "UCSC Genome Bioinformatics Group's suite of biological analysis tools, i.e. the kent utilities";
> +    license = licenses.mit;

@ryantm I decided to go for the unfree license option.

I don't think it matters too much, most bioinf users are used to build from source anyways, and most of them are using it for non-profit I think.

Other libraries using this downstream, most often have similar license mixins as well.
