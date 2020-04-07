From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-good: enable jack plugin
Date: Tue, 07 Apr 2020 19:46:22 +0000
Message-ID: <84543.rc405068185@nixpkgs.nixlore.dev>
In-Reply-To: <84543.rc405026809@nixpkgs.nixlore.dev>
References: <84543@nixpkgs.nixlore.dev> <84543.rc405026809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84543#discussion_r405068185
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
> @@ -29,9 +29,7 @@
>  , mpg123
>  , twolame
>  , gtkSupport ? false, gtk3 ? null
> -  # As of writing, jack2 incurs a Qt dependency (big!) via `ffado`.
> -  # In the future we should probably split `ffado`.

1. I'm changing `jack2` to `libjack2` (the jack client library) which does not depend on `ffado`.
2. `jack2` uses only `ffado.out` which does not depend on Qt.
