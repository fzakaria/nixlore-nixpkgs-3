From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.testpath: build from src instead of pre-built binary
Date: Sat, 09 Feb 2019 20:23:31 +0000
Message-ID: <55492.rc255312201@nixpkgs.nixlore.dev>
In-Reply-To: <55492.patch.850e93ef0219@nixpkgs.nixlore.dev>
References: <55492@nixpkgs.nixlore.dev> <55492.patch.850e93ef0219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55492#discussion_r255312201
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/testpath/default.nix b/pkgs/development/python-modules/testpath/default.nix
> @@ -1,18 +1,22 @@
> [...]
>    src = fetchPypi {
> -    inherit pname version format;
> -    sha256 = "46c89ebb683f473ffe2aab0ed9f12581d4d078308a3cb3765d79c6b2317b0109";
> +    inherit pname version;
> +    sha256 = "b694b3d9288dbd81685c5d2e7140b81365d46c29f5db4bc659de5aa6b98780f8";
>    };
>  
> +  propagatedBuildInputs = lib.optional (pythonOlder "3.4") pathlib2;

If using a python with the stdlib pathlib, it will just use that:
https://github.com/jupyter/testpath/blob/master/testpath/asserts.py#L4-L9

Otherwise it needs this.
