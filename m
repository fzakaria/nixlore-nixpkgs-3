From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sievelib: init at 1.1.1
Date: Mon, 29 Oct 2018 13:10:27 +0000
Message-ID: <48817.rc228916735@nixpkgs.nixlore.dev>
In-Reply-To: <48817.patch.a79b864b38e4@nixpkgs.nixlore.dev>
References: <48817@nixpkgs.nixlore.dev> <48817.patch.a79b864b38e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48817#discussion_r228916735
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sievelib/default.nix b/pkgs/development/python-modules/sievelib/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1sl1fnwr5jdacrrnq2rvzh4vv1dyxd3x31vnqga36gj8h546h7mz";
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/tonioo/sievelib/commit/1deef0e2bf039a0e817ea6f19aaf1947dc9fafbc.patch";

```suggestion
      url = "${meta.homepage}/commit/1deef0e2bf039a0e817ea6f19aaf1947dc9fafbc.patch";
```
