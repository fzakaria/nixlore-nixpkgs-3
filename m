From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkchecker: 9.3.1 -> 9.4.0
Date: Wed, 24 Jul 2019 07:04:06 +0000
Message-ID: <65294.rc306655329@nixpkgs.nixlore.dev>
In-Reply-To: <65294.rc306647649@nixpkgs.nixlore.dev>
References: <65294@nixpkgs.nixlore.dev> <65294.rc306647649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65294#discussion_r306655329
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/linkchecker/default.nix b/pkgs/tools/networking/linkchecker/default.nix
> @@ -1,64 +1,48 @@
> [...]
> -
> -  nativeBuildInputs = [ gettext ];
> -  pythonPath = (with python2Packages; [
> -    requests
> -  ]) ++ [ gettext ];
> -
> -  checkInputs = with python2Packages; [ pytest ];
> +  version = "9.4.0a";

Yep that can happen.

If you'd like to force a rebuild the best way would be to change `sha256` in the fetch function.
`lib` provides `lib.fakeSha256` for this purpose, so we can force a hash mismatch.
