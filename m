From: "scalavision" <scalavision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kent: init at 394
Date: Wed, 30 Sep 2020 08:25:53 +0000
Message-ID: <81550.rc497331252@nixpkgs.nixlore.dev>
In-Reply-To: <81550.rc494038221@nixpkgs.nixlore.dev>
References: <81550@nixpkgs.nixlore.dev> <81550.rc494038221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81550#discussion_r497331252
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

Thanks for the feedback and sorry about the delay @ryantm,

I managed build only the parts that is mit licensed, which still contains a lot of very useful tools. I will make another PR with these packages only, hopefully at the end of the week.

I can then try to ask for a relicense upstream for the other tools and see what happens :-)
