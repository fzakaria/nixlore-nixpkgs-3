From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ocrmypdf: init
Date: Fri, 02 Aug 2019 08:09:13 +0000
Message-ID: <65775.rc310024806@nixpkgs.nixlore.dev>
In-Reply-To: <65775.rc310024087@nixpkgs.nixlore.dev>
References: <65775@nixpkgs.nixlore.dev> <65775.rc310024087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65775#discussion_r310024806
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ocrmypdf/default.nix b/pkgs/development/python-modules/ocrmypdf/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +    pytest_xdist
> +    pytestcov
> +    pytestrunner
> +    python-xmp-toolkit
> +    setuptools
> +  ] ++ runtimeDeps;
> +
> +  runtimeDeps = [

How are these used? From `PATH`? Is this a library or a cli tool? If it's the latter, then the entry point will be wrapped and these tools will be on `PATH`, which i s fine. However, if it's also to be used as a library, then these dependencies cannot be found. Preferably the references to them are patched.
