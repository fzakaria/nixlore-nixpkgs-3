From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gstreamer-1.16.0
Date: Wed, 01 May 2019 17:34:55 +0000
Message-ID: <54398.rc280148002@nixpkgs.nixlore.dev>
In-Reply-To: <54398.rc280125735@nixpkgs.nixlore.dev>
References: <54398@nixpkgs.nixlore.dev> <54398.rc280125735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54398#discussion_r280148002
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
> @@ -85,6 +137,38 @@ stdenv.mkDerivation rec {
> [...]
> +    # Enables all features, so that we know when new dependencies are necessary.
> +    "-Dauto_features=enabled"
> +
> +    "-Dexamples=disabled" # requires many dependencies and probably not useful for our users
> +
> +    "-Ddts=disabled" # required `libdca` library not packaged in nixpkgs as of writing, and marked as "BIG FAT WARNING: libdca is still in early development"
> +    "-Dfaac=${if faacSupport then "enabled" else "disabled"}"
> +    "-Dgsm=disabled" # as of writing, with `gsm` in `buildInputs` we get "GSM plugin is enabled: found libgsm but no headers"; gsm packaging problem?

Yes looks like it.

Even when fixing it (see my [upstream PR](https://gitlab.freedesktop.org/gstreamer/gst-plugins-bad/merge_requests/312) I made based on your comment), it still fails to compile because of:

https://gitlab.freedesktop.org/gstreamer/gst-plugins-bad/merge_requests/312#note_155041
