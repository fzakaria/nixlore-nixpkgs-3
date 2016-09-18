From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bump Falcon to 1.0.0, make the test dependencies optional, add the Hug framework
Date: Sun, 18 Sep 2016 20:52:42 +0000
Message-ID: <18743.rc79314793@nixpkgs.nixlore.dev>
In-Reply-To: <18743.patch.2c8b57819182@nixpkgs.nixlore.dev>
References: <18743@nixpkgs.nixlore.dev> <18743.patch.2c8b57819182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18743#discussion_r79314793
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10778,35 +10778,45 @@ in modules // {
> [...]
>      meta = {
>        description = "An unladen web framework for building APIs and app backends";
>        homepage = http://falconframework.org;
>        license = licenses.asl20;
>        maintainers = with maintainers; [ desiderius ];
>      };
>    });
> +  hug = pkgs.python35Packages.buildPythonPackage rec {

 don't use `pkgs.python35Packages.`
