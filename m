From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Papis bump
Date: Wed, 23 Oct 2019 04:52:23 +0000
Message-ID: <71756.rc337848687@nixpkgs.nixlore.dev>
In-Reply-To: <71756.patch.6392a0eb838b@nixpkgs.nixlore.dev>
References: <71756@nixpkgs.nixlore.dev> <71756.patch.6392a0eb838b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71756#discussion_r337848687
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-doi/default.nix b/pkgs/development/python-modules/python-doi/default.nix
> @@ -0,0 +1,18 @@
> +{ stdenv, buildPythonPackage, fetchFromGitHub }:
> +buildPythonPackage rec {
> +  pname = "python-doi";
> +  version = "0.1.1";

put disabled here
```suggestion
  version = "0.1.1";
  disabled = !isPy3k;
```
