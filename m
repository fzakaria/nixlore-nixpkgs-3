From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Nikola CMS: init at 7.8.3
Date: Mon, 30 Jan 2017 17:07:11 +0000
Message-ID: <22147.rc98489153@nixpkgs.nixlore.dev>
In-Reply-To: <22147.patch.5b752476ef98@nixpkgs.nixlore.dev>
References: <22147@nixpkgs.nixlore.dev> <22147.patch.5b752476ef98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22147#discussion_r98489153
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15315,16 +15439,15 @@ in {
> [...]
>    pygal = buildPythonPackage rec {
> -    version = "2.0.10";
> -    name = "pygal-${version}";
> +    pname = "pygal";
> +    version = "2.3.1";
> +    name = "${pname}-${version}";
>  
>      doCheck = !isPyPy;  # one check fails with pypy

if its only one test, and the test is broken, then surely we can just disable that one test?
