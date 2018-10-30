From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sslib: init at 0.2.0
Date: Tue, 30 Oct 2018 20:04:00 +0000
Message-ID: <47985.rc229465074@nixpkgs.nixlore.dev>
In-Reply-To: <47985.patch.756b7722cc5b@nixpkgs.nixlore.dev>
References: <47985@nixpkgs.nixlore.dev> <47985.patch.756b7722cc5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47985#discussion_r229465074
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -580,6 +580,8 @@ in {
>  
>    spglib = callPackage ../development/python-modules/spglib { };
>  
> +  sslib = disabledIf (!isPy3k) (callPackage ../development/python-modules/sslib { });

disabledIf is intended for non-`buildPythonPackage` expressions. Pass `disabled = !isPy3k;` instead.
