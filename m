From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacspeak: init at 51.0
Date: Sun, 24 Nov 2019 03:23:11 +0000
Message-ID: <73957.rc349901039@nixpkgs.nixlore.dev>
In-Reply-To: <73957@nixpkgs.nixlore.dev>
References: <73957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73957#discussion_r349901039
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/emacspeak/default.nix b/pkgs/applications/audio/emacspeak/default.nix
> @@ -0,0 +1,49 @@
> +{ stdenv, fetchgit, rsync, gnused, emacs, tcl, espeak-classic }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "emacspeak";
> +  version = "50.0";
> +
> +  src = fetchgit {

please use fetchFromGitHub, it's less expensive than pulling down an entire git history
