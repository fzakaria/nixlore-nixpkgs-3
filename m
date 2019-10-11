From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.lazy_import: init at 0.2.2
Date: Fri, 11 Oct 2019 03:06:10 +0000
Message-ID: <70921.rc333810611@nixpkgs.nixlore.dev>
In-Reply-To: <70921.patch.09150c59a869@nixpkgs.nixlore.dev>
References: <70921@nixpkgs.nixlore.dev> <70921.patch.09150c59a869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70921#discussion_r333810611
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lazy_import/default.nix b/pkgs/development/python-modules/lazy_import/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, pytest_xdist
> +, six }:
> +
> +buildPythonPackage rec {
> +  pname = "lazy_import";
> +  version = "0.2.2";
> +
> +  disabled = pythonOlder "2.7" || (isPy3k && pythonOlder "3.4");

should be unnecessary since we only host a limited number of python version.
