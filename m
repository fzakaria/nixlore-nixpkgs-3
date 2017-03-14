From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vulnix: init at 1.2.2
Date: Tue, 14 Mar 2017 07:42:41 +0000
Message-ID: <23863.rc105842588@nixpkgs.nixlore.dev>
In-Reply-To: <23863.patch.70322d8b8706@nixpkgs.nixlore.dev>
References: <23863@nixpkgs.nixlore.dev> <23863.patch.70322d8b8706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23863#discussion_r105842588
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -32014,6 +32014,8 @@ EOF
>      };
>    };
>  
> +  vulnix = callPackage ../tools/security/vulnix { };

`vulnix` is a tool right that one doesn't use to develop with a certain Python env (like e.g. pip or pytest), right? In that case it shouldn't be called from `python-packages.nix` but elsewhere. In that case the expression should have as argument `python` or `pythonPackages` instead of the individual Python packages/functions.
