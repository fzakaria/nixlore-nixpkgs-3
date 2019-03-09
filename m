From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.rfc3986: fix pytest dependency
Date: Sat, 09 Mar 2019 17:52:04 +0000
Message-ID: <57119.rc264008068@nixpkgs.nixlore.dev>
In-Reply-To: <57119.rc264008026@nixpkgs.nixlore.dev>
References: <57119@nixpkgs.nixlore.dev> <57119.rc264008026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57119#discussion_r264008068
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rfc3986/default.nix b/pkgs/development/python-modules/rfc3986/default.nix
> @@ -10,9 +10,9 @@ buildPythonPackage rec {
>      sha256 = "1qf4dyxvjs7mxrxc0gr7gzyn4iflb2wgq01r5pzrxac8rnvy8fmw";
>    };
>  
> -  buildInputs = [ pytest ];
> +  checkInputs = [ pytest ];
>    checkPhase = ''
> -    py.test

ah, nevermind, I did not know `pytest` was the preferred invocation.
