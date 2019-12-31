From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.scipy: 1.3.3 -> 1.4.1 enable tests use github src
Date: Tue, 31 Dec 2019 23:06:10 +0000
Message-ID: <76755.rc362290416@nixpkgs.nixlore.dev>
In-Reply-To: <76755.patch.2deef1594d9e@nixpkgs.nixlore.dev>
References: <76755@nixpkgs.nixlore.dev> <76755.patch.2deef1594d9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76755#discussion_r362290416
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -35,11 +52,9 @@ buildPythonPackage rec {
>    enableParallelBuilding = true;
>  
>    checkPhase = ''
> -    runHook preCheck

This silently breaks `preCheck` and `postCheck` for users trying to use overrides.
