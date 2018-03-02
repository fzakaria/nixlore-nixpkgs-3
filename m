From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Py junos eznc
Date: Fri, 02 Mar 2018 20:02:14 +0000
Message-ID: <36215.rc171949436@nixpkgs.nixlore.dev>
In-Reply-To: <36215.patch.1689c3c53f69@nixpkgs.nixlore.dev>
References: <36215@nixpkgs.nixlore.dev> <36215.patch.1689c3c53f69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36215#discussion_r171949436
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ncclient/default.nix b/pkgs/development/python-modules/ncclient/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "fe6b9c16ed5f1b21f5591da74bfdd91a9bdf69eb4e918f1c06b3c8db307bd32b";
> +  };
> +
> +
> +  propagatedBuildInputs = [
> +    setuptools paramiko lxml libxml2 libxslt

`setuptools` should not be needed here
