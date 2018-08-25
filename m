From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkbd: init at 0.8.18
Date: Sat, 25 Aug 2018 12:46:45 +0000
Message-ID: <45623.rc212797724@nixpkgs.nixlore.dev>
In-Reply-To: <45623.patch.63257c88c3e5@nixpkgs.nixlore.dev>
References: <45623@nixpkgs.nixlore.dev> <45623.patch.63257c88c3e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45623#discussion_r212797724
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xkbd/default.nix b/pkgs/applications/misc/xkbd/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "xkbd-${version}";
> +  version = "0.8.18";
> +
> +	src = fetchFromGitHub {
> +    owner = "mahatma-kaganovich";
> +    repo = "xkbd";
> +    rev = "${name}";

This is the same as `rev = name;`
