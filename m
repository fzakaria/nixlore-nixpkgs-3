From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fplll: 5.2.0 -> 5.2.1, pythonPackages.fpylll: 0.3.0dev -> 0.4.0dev
Date: Wed, 23 May 2018 16:38:20 +0000
Message-ID: <40995.rc190318850@nixpkgs.nixlore.dev>
In-Reply-To: <40995.patch.fe40994c7e6c@nixpkgs.nixlore.dev>
References: <40995@nixpkgs.nixlore.dev> <40995.patch.fe40994c7e6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40995#discussion_r190318850
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fpylll/default.nix b/pkgs/development/python-modules/fpylll/default.nix
> @@ -46,6 +46,11 @@ buildPythonPackage rec {
>      py.test
>    '';
>  
> +  patches = [
> +    # https://github.com/fplll/fpylll/issues/121
> +    ./readme-encoding.patch

Upstream patched it 
https://github.com/fplll/fpylll/commit/8ce149bec06d873b07fa650bd507cadf77d99a99
They're fast :)
