From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.phik: init at 0.9.8
Date: Wed, 16 Oct 2019 23:26:23 +0000
Message-ID: <71248.rc335752720@nixpkgs.nixlore.dev>
In-Reply-To: <71248.patch.e22d5c10edab@nixpkgs.nixlore.dev>
References: <71248@nixpkgs.nixlore.dev> <71248.patch.e22d5c10edab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71248#discussion_r335752720
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -841,6 +841,8 @@ in {
>  
>    phonopy = callPackage ../development/python-modules/phonopy { };
>  
> +  phik = callPackage ../development/python-modules/phik {};

If I read your expression, and particularly the `fetchPyPi` section, it seems that this package is only for `Python3`.
Then, better disable in other cases:
```
phik = disabledIf (!isPy3k) (callPackage ../development/python-modules/phik {                                                                           
  inherit (pkgs) pkgconfig;                                                                                                                                       
});
```

That would not allow users to install `python2Packages.phik` .
