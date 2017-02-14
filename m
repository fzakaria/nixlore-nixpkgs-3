From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aenum: Init at 1.4.7
Date: Tue, 14 Feb 2017 02:05:23 +0000
Message-ID: <22748.rc100946230@nixpkgs.nixlore.dev>
In-Reply-To: <22748.rc100945484@nixpkgs.nixlore.dev>
References: <22748@nixpkgs.nixlore.dev> <22748.rc100945484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22748#discussion_r100946230
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aenum/default.nix b/pkgs/development/python-modules/aenum/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "aenum";
> +  version = "1.4.7";
> +  name = "${pname}-${version}";
> +
> +  src = fetchPypi {
> +    inherit pname version;

fetchPypi (defined in `pkgs/top-level/python-packages.nix`) takes pname and version. Do you mean, put the expression in `pkgs/top-level/python-packages.nix`?  I was [asked](https://github.com/NixOS/nixpkgs/pull/22689#issuecomment-279448687) earlier to put the new expressions in `python-modules`
