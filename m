From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openrazer: init at 2.6.0
Date: Wed, 28 Aug 2019 17:08:49 +0000
Message-ID: <64552.rc318694724@nixpkgs.nixlore.dev>
In-Reply-To: <64552.patch.d2c4d4d6b69d@nixpkgs.nixlore.dev>
References: <64552@nixpkgs.nixlore.dev> <64552.patch.d2c4d4d6b69d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64552#discussion_r318694724
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19623,6 +19625,8 @@ in
>  
>    openmpt123 = callPackage ../applications/audio/openmpt123 { };
>  
> +  openrazer-daemon = python3.pkgs.openrazer-daemon;

`openrazer-daemon = with python3Packages; toPythonApplication openrazor-daemon;`
