From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages: new and updates
Date: Wed, 06 Sep 2017 13:42:26 +0000
Message-ID: <29017.rc137270250@nixpkgs.nixlore.dev>
In-Reply-To: <29017.patch.845f6fbf7aa3@nixpkgs.nixlore.dev>
References: <29017@nixpkgs.nixlore.dev> <29017.patch.845f6fbf7aa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29017#discussion_r137270250
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1730,6 +1730,8 @@ in {
>      };
>    };
>  
> +  comp = callPackage ../applications/video/comp { };

This is an application and should therefore be called directly from `all-packages.nix`, and not via `python-packages.nix`.
