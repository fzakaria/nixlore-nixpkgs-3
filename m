From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] khal: standardize derivation
Date: Sat, 25 Apr 2020 13:13:34 +0000
Message-ID: <85993.rc415060710@nixpkgs.nixlore.dev>
In-Reply-To: <85993.patch.119372f34beb@nixpkgs.nixlore.dev>
References: <85993@nixpkgs.nixlore.dev> <85993.patch.119372f34beb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85993#discussion_r415060710
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20288,7 +20288,7 @@ in
>  
>    kgraphviewer = libsForQt5.callPackage ../applications/graphics/kgraphviewer { };
>  
> -  khal = callPackage ../applications/misc/khal { };
> +  khal = python3.pkgs.callPackage ../applications/misc/khal { };

How can I override this with python38?
