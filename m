From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sage: 8.2 -> 8.3
Date: Tue, 10 Jul 2018 14:00:15 +0000
Message-ID: <43281.rc201353575@nixpkgs.nixlore.dev>
In-Reply-To: <43281.rc201349380@nixpkgs.nixlore.dev>
References: <43281@nixpkgs.nixlore.dev> <43281.rc201349380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43281#discussion_r201353575
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipython/5.nix b/pkgs/development/python-modules/ipython/5.nix
> @@ -38,6 +39,14 @@ buildPythonPackage rec {
>      substituteInPlace setup.py --replace "'gnureadline'" " "
>    '';
>  
> +  patches = [
> +    (fetchpatch {

Because sage applied that patch and relies on it. As I said in the PR description, I'm guessing/hoping there will be a new ipython release before the final sage 8.3. So that patch will likely never make it into nixpkgs master.
