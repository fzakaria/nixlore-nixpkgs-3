From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.discordpy: init at 0.15.1
Date: Sun, 11 Dec 2016 16:35:44 +0000
Message-ID: <21076.rc91859402@nixpkgs.nixlore.dev>
In-Reply-To: <21076.patch.0f97f71525f9@nixpkgs.nixlore.dev>
References: <21076@nixpkgs.nixlore.dev> <21076.patch.0f97f71525f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21076#discussion_r91859402
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -610,6 +634,16 @@ in {
>      };
>    };
>  
> +  aiohttp_1_0 = self.aiohttp.override rec {

Is this version really needed? Having multiple versions of a library starts to become problematic as soon as they would end up in one closure.
