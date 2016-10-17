From: "phanimahesh" <phanimahesh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlterm: fix mouse keybinding with numlock
Date: Mon, 17 Oct 2016 13:12:58 +0000
Message-ID: <19613.rc83639282@nixpkgs.nixlore.dev>
In-Reply-To: <19613.patch.9c7309272f7b@nixpkgs.nixlore.dev>
References: <19613@nixpkgs.nixlore.dev> <19613.patch.9c7309272f7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19613#discussion_r83639282
X-GitHub-Login: phanimahesh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mlterm/default.nix b/pkgs/applications/misc/mlterm/default.nix
> @@ -20,6 +20,8 @@ stdenv.mkDerivation rec {
>      harfbuzz fribidi m17n_lib openssl libssh2
>    ];
>  
> +  patches = [ ./x_shortcut.c.patch ]; #fixes numlock in 3.7.2. https://bitbucket.org/arakiken/mlterm/commits/4820d42c7abfe1760a5ea35492c83be469c642b3
> +

If the patch can't be used directly from upstream, maybe add a note here that it has to be removed for next point release?
