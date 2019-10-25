From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythondialog: init at 3.4.0
Date: Fri, 25 Oct 2019 14:09:54 +0000
Message-ID: <68636.rc339072038@nixpkgs.nixlore.dev>
In-Reply-To: <68636.patch.026b43042c16@nixpkgs.nixlore.dev>
References: <68636@nixpkgs.nixlore.dev> <68636.patch.026b43042c16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68636#discussion_r339072038
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythondialog/default.nix b/pkgs/development/python-modules/pythondialog/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +, fetchPypi
> +, isPy3k
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pythondialog";
> +  version = "3.4.0";
> +  disabled = !isPy3k;

Can't you just combine the `pythondialog` of Python 2 and 3 in one `buildPythonPackage`? Worst case (if they are too different) just in the same file?
