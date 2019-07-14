From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Build Tensorflow and libtensorflow from source
Date: Sun, 14 Jul 2019 16:56:31 +0000
Message-ID: <64716.rc303252533@nixpkgs.nixlore.dev>
In-Reply-To: <64716.rc303239251@nixpkgs.nixlore.dev>
References: <64716@nixpkgs.nixlore.dev> <64716.rc303239251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64716#discussion_r303252533
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, bazel, cacert, enableNixHacks ? true }:

I didn't actually eliminate them, instead I force-enabled them by default for all Nix Bazel builds :D They are needed in the builder to ensure `NIX_*` environment variables always get passed.
