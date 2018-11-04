From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Small refactoring in coqPackages
Date: Sun, 04 Nov 2018 06:59:02 +0000
Message-ID: <49456.rc230577481@nixpkgs.nixlore.dev>
In-Reply-To: <49456.rc230562605@nixpkgs.nixlore.dev>
References: <49456@nixpkgs.nixlore.dev> <49456.rc230562605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49456#discussion_r230577481
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
> @@ -54,7 +54,8 @@ in rec {
>  
>    mkCoqPackages = coq:
>      let self = mkCoqPackages' self coq; in
> -    filterCoqPackages coq self;
> +    if coq.doNotFilter or false then self

Alright. Let me add some documentation.
