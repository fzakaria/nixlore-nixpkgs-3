From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gita: init at 0.7.3
Date: Mon, 11 Feb 2019 08:15:37 +0000
Message-ID: <55533.rc255405561@nixpkgs.nixlore.dev>
In-Reply-To: <55533.r201980805@nixpkgs.nixlore.dev>
References: <55533@nixpkgs.nixlore.dev> <55533.r201980805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55533#discussion_r255405561
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gita/default.nix b/pkgs/applications/version-management/gita/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  pname = "gita";
> +
> +  src = python3Packages.fetchPypi {
> +    inherit pname version;
> +    sha256 = "05sv16m73slldsy73x9s4l3q0md5zpxzg9x9hm2gg6h1dfi6q1r0";
> +  };
> +
> +  pythonPath = with python3Packages; [

```suggestion
  propagatedBuildInputs = with python3Packages; [
```
