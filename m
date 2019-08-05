From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve sequoia package expression
Date: Mon, 05 Aug 2019 05:04:53 +0000
Message-ID: <65724.rc310439278@nixpkgs.nixlore.dev>
In-Reply-To: <65724.rc310127742@nixpkgs.nixlore.dev>
References: <65724@nixpkgs.nixlore.dev> <65724.rc310127742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65724#discussion_r310439278
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4657,6 +4657,10 @@ in {
>  
>    seqdiag = callPackage ../development/python-modules/seqdiag { };
>  
> +  sequoia = toPythonModule (pkgs.sequoia.override {
> +    pythonSupport = true;

@FRidh I've made a decision and pushed it. Please tell me your opinion and so we could continue on merging this.
