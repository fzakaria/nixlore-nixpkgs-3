From: "antoinerg" <antoinerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.dash: init at 1.8.0
Date: Fri, 17 Jan 2020 16:50:23 +0000
Message-ID: <77837.rc368034771@nixpkgs.nixlore.dev>
In-Reply-To: <77837.rc367696904@nixpkgs.nixlore.dev>
References: <77837@nixpkgs.nixlore.dev> <77837.rc367696904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77837#discussion_r368034771
X-GitHub-Login: antoinerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dash-core-components/default.nix b/pkgs/development/python-modules/dash-core-components/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +, fetchurl
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "dash-core-components";
> +  version = "1.7.0";
> +
> +  src = fetchurl {

@jonringer I initially gave up on `fetchPypi` because it wasn't working for me. I just realized it's because the package name should have underscores instead of dashes. It's now fixed for all packages in 4f0952022dcd5314aa6b56a98901155110c3294a.
