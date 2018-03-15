From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: add a binary wheel release for Darwin
Date: Thu, 15 Mar 2018 15:07:17 +0000
Message-ID: <37044.rc174816916@nixpkgs.nixlore.dev>
In-Reply-To: <37044.patch.17c67148b95b@nixpkgs.nixlore.dev>
References: <37044@nixpkgs.nixlore.dev> <37044.patch.17c67148b95b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37044#discussion_r174816916
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +# tensorflow is built from a downloaded wheel because the source
> +# build doesn't yet work on Darwin.
> +
> +buildPythonPackage rec {
> +  pname = "tensorflow";
> +  version = "1.5.0";
> +  name = "${pname}-${version}";

The `name` attribute is added by `buildPython*` and should therefore be removed.
