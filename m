From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] emacs: Make the application bundle name configurable
Date: Sun, 20 Oct 2019 17:54:36 +0000
Message-ID: <71459.rc336789132@nixpkgs.nixlore.dev>
In-Reply-To: <71459@nixpkgs.nixlore.dev>
References: <71459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71459#discussion_r336789132
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix
> @@ -33,6 +33,7 @@ stdenv.mkDerivation rec {
>    name = "emacs-${version}${versionModifier}";
>    version = "26.3";
>    versionModifier = "";
> +  appName = "Emacs";            # used by Darwin systems in emacs/wrapper.nix

Wouldn't it be better to accept this as an argument to the function that returns the derivation and stick the attribute in `passthru`?
That way changing the `appName` would not cause a rebuild of emacs but just the wrapper.
