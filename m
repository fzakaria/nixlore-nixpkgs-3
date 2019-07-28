From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: wxPython: init at 4.0.6
Date: Sun, 28 Jul 2019 17:08:47 +0000
Message-ID: <64047.rc308009988@nixpkgs.nixlore.dev>
In-Reply-To: <64047.rc308009773@nixpkgs.nixlore.dev>
References: <64047@nixpkgs.nixlore.dev> <64047.rc308009773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64047#discussion_r308009988
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4660,6 +4660,11 @@ in {
>      inherit (pkgs) pkgconfig;
>    };
>  
> +  wxPython_4_0 = callPackage ../development/python-modules/wxPython/4.0.nix {

Also, since wxPython 3.0 does not support Python 3, we might want to make the `wxPython` package point to 4.0 on Python 3. Even if some packages aren't compatible, it seems better than having every package that uses wxPython fail to evaluate on Python 3.
