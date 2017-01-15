From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Couchpotato: init at 3.0.1 + couchpotato module
Date: Sun, 15 Jan 2017 15:48:13 +0000
Message-ID: <21907.rc96140550@nixpkgs.nixlore.dev>
In-Reply-To: <21907.r16716866@nixpkgs.nixlore.dev>
References: <21907@nixpkgs.nixlore.dev> <21907.r16716866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21907#discussion_r96140550
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1178,6 +1178,45 @@ in {
>      };
>    };
>  
> +  couchpotato = buildPythonPackage rec {

couchpotato is used as an application and not as a library. Therefore, it doesn't belong in `python-packages.nix`. Instead, it should fit somewhere else in Nixpkgs tree based on what it is/does.
