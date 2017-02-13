From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polybar: init at 3.0.4
Date: Mon, 13 Feb 2017 18:33:53 +0000
Message-ID: <22222.rc100863493@nixpkgs.nixlore.dev>
In-Reply-To: <22222.patch.2ad43792ad51@nixpkgs.nixlore.dev>
References: <22222@nixpkgs.nixlore.dev> <22222.patch.2ad43792ad51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22222#discussion_r100863493
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/polybar/default.nix b/pkgs/applications/misc/polybar/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +assert i3Support     -> ! i3GapsSupport && jsoncpp != null && i3      != null;
> +assert i3GapsSupport -> ! i3Support     && jsoncpp != null && i3-gaps != null;
> +
> +stdenv.mkDerivation rec {
> +    name = "polybar-${version}";
> +    version = "3.0.4";
> +    src = fetchgit {

You should use `fetchFromGithub` here, which [downloads less data](https://nixos.org/nixpkgs/manual/#sec-sources)
