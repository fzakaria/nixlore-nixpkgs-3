From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.rcfile: init at 0.1.4
Date: Fri, 11 Oct 2019 02:59:08 +0000
Message-ID: <70925.rc333809637@nixpkgs.nixlore.dev>
In-Reply-To: <70925.patch.472380979d8d@nixpkgs.nixlore.dev>
References: <70925@nixpkgs.nixlore.dev> <70925.patch.472380979d8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70925#discussion_r333809637
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rcfile/default.nix b/pkgs/development/python-modules/rcfile/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +, pythonOlder, isPy3k
> +, nose }:
> +
> +buildPythonPackage rec {
> +  pname = "rcfile";
> +  version = "0.1.4";
> +
> +  disabled = pythonOlder "2.6" || (isPy3k && pythonOlder "3.3");

we only carry python2.7,3.5,3.6,3.7,3.8 and only build the (full) package sets for 2.7 and 3.7. This check should be unnecessary
