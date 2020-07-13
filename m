From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcstar: init at 1.7.2 + perl package dependencies
Date: Mon, 13 Jul 2020 16:20:35 +0000
Message-ID: <83021.rc453770490@nixpkgs.nixlore.dev>
In-Reply-To: <83021.rc453760968@nixpkgs.nixlore.dev>
References: <83021@nixpkgs.nixlore.dev> <83021.rc453760968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83021#discussion_r453770490
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gcstar/default.nix b/pkgs/applications/misc/gcstar/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +      owner = "Kerenoc";
> +      repo = "GCstar";
> +      rev = "v${version}";
> +      sha256 = "1vqfff33sssvlvsva1dflggmwl00j5p64sn1669f9wrbvjkxgpv4";
> +    };
> +
> +  perlDeps = [
> +    perl

I am afraid I don't get this one... I am not that strong at syntax... do you mean something like

`perlDeps = perl + perlPackages [ package1 package2 .... ]`

(I know that it is syntactically wrong but don't know how to fix it off the top of my head)
