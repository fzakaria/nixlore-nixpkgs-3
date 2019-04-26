From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pysnooper: init at 0.3.0
Date: Fri, 26 Apr 2019 12:31:14 +0000
Message-ID: <60228.rc278927227@nixpkgs.nixlore.dev>
In-Reply-To: <60228.rc278896548@nixpkgs.nixlore.dev>
References: <60228@nixpkgs.nixlore.dev> <60228.rc278896548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60228#discussion_r278927227
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysnooper/default.nix b/pkgs/development/python-modules/pysnooper/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  doCheck = false;
> +  propagatedBuildInputs = [
> +    six
> +    future
> +    decorator
> +  ];
> +
> +  meta = with stdenv.lib; {

I currently pushed this change. Sorry for my ignorance but when I change this and try to build with:
```
nix-build -I ~/devel/nixpkgs -E "with import <nixpkgs> {}; python3Packages.callPackage ~/devel/nixpkgs/pkgs/development/python-modules/pysnooper/default.nix { }"
```
I get: "error: undefined variable 'lib' at ..."
Am I missing something?
