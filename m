From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aravis: init at 0.5.13
Date: Tue, 25 Sep 2018 04:07:15 +0000
Message-ID: <45274.rc220053563@nixpkgs.nixlore.dev>
In-Reply-To: <45274.patch.4ef6ce5953ed@nixpkgs.nixlore.dev>
References: <45274@nixpkgs.nixlore.dev> <45274.patch.4ef6ce5953ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45274#discussion_r220053563
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aravis/default.nix b/pkgs/development/libraries/aravis/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  stdenv.mkDerivation rec {
> +
> +    pname = "aravis";
> +    version = "0.5.13";
> +    name = "${pname}-${version}";
> +
> +    src = fetchurl {

Please use `fetchFromGitHub` instead of `fetchurl` because it relies on the hash of the contents of the repository instead of the hash of a tarball, and it would allow us to fix all GitHub src fetchers, if GitHub changes something about how it works.
