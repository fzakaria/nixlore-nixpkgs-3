From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird: add option to enable calendar
Date: Wed, 12 Apr 2017 17:55:37 +0000
Message-ID: <24851.rc111218264@nixpkgs.nixlore.dev>
In-Reply-To: <24851.patch.f94e0a0dc72d@nixpkgs.nixlore.dev>
References: <24851@nixpkgs.nixlore.dev> <24851.patch.f94e0a0dc72d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24851#discussion_r111218264
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird/default.nix b/pkgs/applications/networking/mailreaders/thunderbird/default.nix
> @@ -7,7 +7,7 @@
>  , autoconf213, which, m4
>  , writeScript, xidel, common-updater-scripts, coreutils, gnused, gnugrep, curl
>  , enableGTK3 ? false, gtk3, wrapGAppsHook
> -, debugBuild ? false
> +, debugBuild ? false, config

Please don't use `config` in a derivation, instead make a new flag argument (`enableCalendar` or something like that). You can set this flag from `config` in `all-packages.nix`. Personally I think that `config` shouldn't be used for single-package options.
