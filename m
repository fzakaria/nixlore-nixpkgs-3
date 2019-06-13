From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cd-hit: init at 4.8.1
Date: Thu, 13 Jun 2019 12:44:46 +0000
Message-ID: <58362.rc293357491@nixpkgs.nixlore.dev>
In-Reply-To: <58362.rc292716170@nixpkgs.nixlore.dev>
References: <58362@nixpkgs.nixlore.dev> <58362.rc292716170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58362#discussion_r293357491
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/cd-hit/default.nix b/pkgs/applications/science/biology/cd-hit/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  makeFlags = [ "PREFIX=$(out)/bin" ];
> +
> +  preInstall = "mkdir -p $out/bin";
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/FET.pl --prefix PERL5LIB : $PERL5LIB
> +    wrapProgram $out/bin/plot_2d.pl --prefix PERL5LIB : $PERL5LIB
> +    wrapProgram $out/bin/clstr_list_sort.pl --prefix PERL5LIB : $PERL5LIB

Yes, they need input/output files passed as arguments, or they die without an explicit error code.
