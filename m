From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] django: add 2.0 release
Date: Fri, 22 Dec 2017 08:36:44 +0000
Message-ID: <32852.rc158448484@nixpkgs.nixlore.dev>
In-Reply-To: <32852.patch.f85da5ac6c83@nixpkgs.nixlore.dev>
References: <32852@nixpkgs.nixlore.dev> <32852.patch.f85da5ac6c83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32852#discussion_r158448484
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django/2_0.nix b/pkgs/development/python-modules/django/2_0.nix
> @@ -0,0 +1,42 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "Django";
> +  name = "${pname}-${version}";
> +  version = "2.0";
> +
> +  disabled = !isPy3k;
> +
> +  src = fetchurl {

fetchPypi?
