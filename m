From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qvim, vim_configurable: get rid of composableDerivation
Date: Sat, 21 Jul 2018 14:56:56 +0000
Message-ID: <43886.rc204212816@nixpkgs.nixlore.dev>
In-Reply-To: <43886.patch.9cb1e7a1f3f2@nixpkgs.nixlore.dev>
References: <43886@nixpkgs.nixlore.dev> <43886.patch.9cb1e7a1f3f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43886#discussion_r204212816
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/qvim.nix b/pkgs/applications/editors/vim/qvim.nix
> @@ -1,110 +1,94 @@
> [...]
> +  name = "qvim-7.4." + tag;
>  
> -    name = "qvim-7.4." + tag;
> +  enableParallelBuilding = true; # test this
>  
> -    enableParallelBuilding = true; # test this
> -
> -    src = fetchgit {

Is this actually different from vim_configurable? It looks like a copy-paste with a different source and that's already configurable (eg. nox)
