From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pipreqs: init at 0.4.9 | pythonPackage.yarg: init at 0.1.9
Date: Fri, 28 Dec 2018 10:15:51 +0000
Message-ID: <52647.rc244295407@nixpkgs.nixlore.dev>
In-Reply-To: <52647.rc244172661@nixpkgs.nixlore.dev>
References: <52647@nixpkgs.nixlore.dev> <52647.rc244172661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52647#discussion_r244295407
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pipreqs/default.nix b/pkgs/tools/misc/pipreqs/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, pythonPackages }:

If I understand it correctly, the Python 2 version of pipreqs cannot be used to read Python 3 source code and vice versa. In that case, this is a package that can be used with different Python versions and has to be put into `python-packages.nix`.
Please also add a comment explaining the choice.
