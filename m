From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.serversyncstorage: disable if cornice.version != 0.17
Date: Thu, 25 Apr 2019 11:28:54 +0000
Message-ID: <59884.rc278508068@nixpkgs.nixlore.dev>
In-Reply-To: <59884.rc278482179@nixpkgs.nixlore.dev>
References: <59884@nixpkgs.nixlore.dev> <59884.rc278482179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59884#discussion_r278508068
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/serversyncstorage/default.nix b/pkgs/development/python-modules/serversyncstorage/default.nix
> @@ -38,6 +37,7 @@ buildPythonPackage rec {
>    ];
>  
>    meta = with stdenv.lib; {
> +    broken = !(isPy27 && cornice.version == "0.17");

I checked, `serversyncstorage` has barely changed since https://github.com/NixOS/nixpkgs/pull/54739, so it will still require cornice 0.17. And having different versions of cornice in the dependency graph breaks, that was the reason for https://github.com/NixOS/nixpkgs/pull/54739. So I'm afraid we really do need to pin the older version of cornice.
