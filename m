From: "afldcr" <afldcr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polybar: init at 3.0.4
Date: Thu, 16 Feb 2017 16:54:53 +0000
Message-ID: <22222.rc101570412@nixpkgs.nixlore.dev>
In-Reply-To: <22222.rc100863493@nixpkgs.nixlore.dev>
References: <22222@nixpkgs.nixlore.dev> <22222.rc100863493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22222#discussion_r101570412
X-GitHub-Login: afldcr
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

Sadly fetchFromGitHub doesn't include submodules, which causes the build process to break.
