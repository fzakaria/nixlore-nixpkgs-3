From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plata-theme: 0.7.6 -> 0.8.0
Date: Wed, 22 May 2019 09:32:54 +0000
Message-ID: <61844.rc286398365@nixpkgs.nixlore.dev>
In-Reply-To: <61844.patch.87783a2900ba@nixpkgs.nixlore.dev>
References: <61844@nixpkgs.nixlore.dev> <61844.patch.87783a2900ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61844#discussion_r286398365
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/plata/default.nix b/pkgs/data/themes/plata/default.nix
> @@ -37,7 +42,9 @@ stdenv.mkDerivation rec {
>      inkscape
>      libxml2
>      gnome2.glib.dev
> -  ];
> +  ]
> +  ++ stdenv.lib.optional parallelSupport parallel

You still have `parallel` in the list above, so I guess building with `parallelSupport = false` may fail.

What's the reason for having a conditional parallel build now?
