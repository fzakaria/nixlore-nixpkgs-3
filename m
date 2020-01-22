From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sway: 1.2 -> 1.4, wlroots: 0.8.1 -> 0.10.0
Date: Wed, 22 Jan 2020 20:42:27 +0000
Message-ID: <76787.rc369791899@nixpkgs.nixlore.dev>
In-Reply-To: <76787.rc369790111@nixpkgs.nixlore.dev>
References: <76787@nixpkgs.nixlore.dev> <76787.rc369790111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76787#discussion_r369791899
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/cage/default.nix b/pkgs/applications/window-managers/cage/default.nix
> @@ -1,19 +1,25 @@
> [...]
>  , xwayland ? null
>  }:
>  
>  stdenv.mkDerivation rec {
> -  pname = "cage";
> -  version = "0.1.1";
> +  pname = "cage-unstable";
> +  version = "2020-01-18";

That's actually a common misconception, see: https://github.com/NixOS/nixpkgs/issues/68518

But it does seem a bit strange and there are arguments for both variants (though I also tend towards `pname` as version should start with a digit).
