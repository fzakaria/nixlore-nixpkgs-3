From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cntk: init at 2.2
Date: Wed, 18 Oct 2017 12:11:02 +0000
Message-ID: <30492.rc145394356@nixpkgs.nixlore.dev>
In-Reply-To: <30492@nixpkgs.nixlore.dev>
References: <30492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30492#discussion_r145394356
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Theano/default.nix b/pkgs/development/python-modules/Theano/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +in buildPythonPackage rec {
> +  name = "Theano-${version}";
> +  version = "0.9.0";
> +
> +  disabled = isPyPy || pythonOlder "2.6" || (isPy3k && pythonOlder "3.3");
> +
> +  src = fetchurl {

fetchPypi
