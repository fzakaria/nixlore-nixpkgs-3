From: "jeroendehaas" <jeroendehaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dash: init at 1.3.0
Date: Thu, 19 Sep 2019 18:49:05 +0000
Message-ID: <69110.rc326330068@nixpkgs.nixlore.dev>
In-Reply-To: <69110.rc326317102@nixpkgs.nixlore.dev>
References: <69110@nixpkgs.nixlore.dev> <69110.rc326317102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69110#discussion_r326330068
X-GitHub-Login: jeroendehaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dash-core-components/default.nix b/pkgs/development/python-modules/dash-core-components/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "dash-core-components";
> +  version = "1.2.0";
> +
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "dash_core_components";

Please note that the package name uses hyphens but the filenames use underscores. `inherit pname` results in a 404:

```
curl: (22) The requested URL returned error: 404
error: cannot download dash-html-components-1.0.1.tar.gz from any mirror
builder for '/nix/store/6ks0am4r6qdqr3xciy76bh0z9dqlcahs-dash-html-components-1.0.1.tar.gz.drv' failed with exit code 1
```
