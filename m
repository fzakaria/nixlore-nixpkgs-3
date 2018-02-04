From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pybase64: init at 0.2.1
Date: Sun, 04 Feb 2018 18:51:39 +0000
Message-ID: <34589.rc165853767@nixpkgs.nixlore.dev>
In-Reply-To: <34589.patch.14da2e22b40d@nixpkgs.nixlore.dev>
References: <34589@nixpkgs.nixlore.dev> <34589.patch.14da2e22b40d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34589#discussion_r165853767
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3839,7 +3839,8 @@ in {
>      };
>    });
>  
> -  nose-parameterized = callPackage ../development/python-modules/nose-parameterized {};
> +  nose-parameterized = builtins.trace "Warning: `nose-parameterized` is deprecated! Use `parameterized` instead."

`lib.warn`
