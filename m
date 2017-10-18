From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Build Tensorflow from source
Date: Wed, 18 Oct 2017 11:31:00 +0000
Message-ID: <30434.rc145386290@nixpkgs.nixlore.dev>
In-Reply-To: <30434@nixpkgs.nixlore.dev>
References: <30434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30434#discussion_r145386290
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
