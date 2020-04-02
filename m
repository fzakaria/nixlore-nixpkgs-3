From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] guix: init at 1.1.0
Date: Thu, 02 Apr 2020 23:07:26 +0000
Message-ID: <84004.rc402646778@nixpkgs.nixlore.dev>
In-Reply-To: <84004.patch.6c1697d3f792@nixpkgs.nixlore.dev>
References: <84004@nixpkgs.nixlore.dev> <84004.patch.6c1697d3f792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84004#discussion_r402646778
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-git/default.nix b/pkgs/development/guile-modules/guile-git/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    buildInputs = [ guile ];
> +  };
> +in stdenv.mkDerivation rec {
> +  pname = "guile-git";
> +  version = "0.3.0";
> +
> +  src = fetchurl {
> +    url = "https://gitlab.com/${pname}/${pname}/-/archive/v${version}/${pname}-v${version}.tar.gz";

Is there a reason we can't `fetchFromGitLab`?

---

Nitpick:

It might be just me, but I don't think `pname` should be substituted everywhere -- maybe the last 2 substitutions (`pname` and `version`) are fine, but... meh. I'd rather see something more like `https://gitlab.com/guile-git/guile-git/.....`.
