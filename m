From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnotify: use 3rd party patch to support replacing a notification
Date: Mon, 20 Jan 2020 01:10:18 +0000
Message-ID: <68407.rc368340317@nixpkgs.nixlore.dev>
In-Reply-To: <68407.rc366621286@nixpkgs.nixlore.dev>
References: <68407@nixpkgs.nixlore.dev> <68407.rc366621286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68407#discussion_r368340317
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnotify/default.nix b/pkgs/development/libraries/libnotify/default.nix
> @@ -22,10 +22,20 @@ stdenv.mkDerivation rec {
> [...]
> +    # add support for replacing an existing notification
> +    (
> +      fetchpatch {
> +        url = "https://launchpadlibrarian.net/105791133/print-and-replace-id-v3.patch";
> +        sha256 = "1lfk5msv81brz7f7srxi4s4l02nasskzmpq0b9ch8hbn79z86g0b";
> +      }
> +    )
>    ];

Actually, upstream is open to accepting the change there, so I'd rather handle this properly where it belongs.
