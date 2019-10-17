From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.phik: init at 0.9.8
Date: Thu, 17 Oct 2019 00:20:28 +0000
Message-ID: <71248.rc335764354@nixpkgs.nixlore.dev>
In-Reply-To: <71248.rc335752720@nixpkgs.nixlore.dev>
References: <71248@nixpkgs.nixlore.dev> <71248.rc335752720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71248#discussion_r335764354
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -841,6 +841,8 @@ in {
>  
>    phonopy = callPackage ../development/python-modules/phonopy { };
>  
> +  phik = callPackage ../development/python-modules/phik {};

it should be moved into the expression it self, just a `disabled = !isPy3k` should suffice
