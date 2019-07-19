From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Handbrake build on Darwin by turning off GUI support
Date: Fri, 19 Jul 2019 15:29:24 +0000
Message-ID: <63643.rc305409611@nixpkgs.nixlore.dev>
In-Reply-To: <63643.rc296444393@nixpkgs.nixlore.dev>
References: <63643@nixpkgs.nixlore.dev> <63643.rc296444393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63643#discussion_r305409611
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -14,20 +14,31 @@
> [...]
> +  # Darwin-specific
> +  AudioToolbox ? null,
> +  Foundation ? null,
> +  libobjc ? null,
> +  VideoToolbox ? null,
> +  # GTK. This is not available on Darwin, since libappindicator-gtk3 is not
> +  # supported there.
> +  useGtk ? !stdenv.isDarwin, wrapGAppsHook ? null,

I don't think that libappindicator-gtk3 is needed by handbrake at all! I can't find it in any build script. Perhaps we can just remove that everywhere.

libgudev & udev are optional dependencies, but can be just added on linux. Otherwise gtk support should just work.
