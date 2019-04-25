From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.serversyncstorage: disable if cornice.version != 0.17
Date: Thu, 25 Apr 2019 11:23:04 +0000
Message-ID: <59884.rc278506395@nixpkgs.nixlore.dev>
In-Reply-To: <59884.rc278482179@nixpkgs.nixlore.dev>
References: <59884@nixpkgs.nixlore.dev> <59884.rc278482179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59884#discussion_r278506395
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

Ah, I found the original reason: `serversyncstorage` required cornice v0.17 and did not work with any later version (see https://github.com/NixOS/nixpkgs/pull/54739).
And [it looks like it is still the case](https://github.com/mozilla-services/server-syncstorage/blob/e7946d1f73369a431e8743d8e10387385f7d812a/requirements.txt#L6)
