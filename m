From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbd: add which to buildInputs
Date: Fri, 14 Sep 2018 13:11:13 +0000
Message-ID: <46635.rc217707039@nixpkgs.nixlore.dev>
In-Reply-To: <46635.patch.36bca31e884b@nixpkgs.nixlore.dev>
References: <46635@nixpkgs.nixlore.dev> <46635.patch.36bca31e884b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46635#discussion_r217707039
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nbd/default.nix b/pkgs/tools/networking/nbd/default.nix
> @@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
>    patches = [ ./dont-run-make-in-broken-systemd-subdir.patch ];
>  
>    buildInputs =
> -    [ pkgconfig glib ]
> +    [ pkgconfig glib which ]

Can you add this to `nativeBuildInputs` instead? Also `pkgconfig` belongs there.
