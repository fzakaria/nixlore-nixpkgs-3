From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.labelbox: init at 2.1
Date: Thu, 12 Sep 2019 16:47:36 +0000
Message-ID: <68097.rc323843839@nixpkgs.nixlore.dev>
In-Reply-To: <68097.patch.4791521864c6@nixpkgs.nixlore.dev>
References: <68097@nixpkgs.nixlore.dev> <68097.patch.4791521864c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68097#discussion_r323843839
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/labelbox/default.nix b/pkgs/development/python-modules/labelbox/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, pytest
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "labelbox";
> +  version = "2.0.1";
> +
> +  src = fetchgit {

fetchFromGitHub should be preferred, it just does a tarball instead of the entire git history
```suggestion
  src = fetchFromGitHub {
    owner = "labelbox";
    repo = "labelbox-python";
    rev = ...
    ...
```
