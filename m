From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy3: init at 6.0.0
Date: Mon, 05 Feb 2018 05:43:00 +0000
Message-ID: <34066.rc165885445@nixpkgs.nixlore.dev>
In-Reply-To: <34066.rc162805111@nixpkgs.nixlore.dev>
References: <34066@nixpkgs.nixlore.dev> <34066.rc162805111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34066#discussion_r165885445
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6922,13 +6923,21 @@ with pkgs;
>      python = python27.override{x11Support=true;};
>      db = db.override { dbmSupport = true; };
>    };
> +  pypy3 = callPackage ../development/interpreters/python/pypy/3 {

Alright, but note that upstream names its directories `2.7` and `3`, and has no intention to support 3.5 and 3.6 simultaneously.
