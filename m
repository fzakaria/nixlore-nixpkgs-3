From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] guix: init at 1.1.0
Date: Thu, 02 Apr 2020 23:09:07 +0000
Message-ID: <84004.rc402647400@nixpkgs.nixlore.dev>
In-Reply-To: <84004.patch.6bf2ed0d2bde@nixpkgs.nixlore.dev>
References: <84004@nixpkgs.nixlore.dev> <84004.patch.6bf2ed0d2bde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84004#discussion_r402647400
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-ssh/default.nix b/pkgs/development/guile-modules/guile-ssh/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +, autoreconfHook, pkg-config, texinfo, which
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "guile-ssh";
> +  version = "0.12.0";
> +
> +  src = fetchurl {

Any reason you didn't use `fetchFromGitHub` here?
