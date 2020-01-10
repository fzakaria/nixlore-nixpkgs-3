From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxPackages.tor-browser*, tor-browser-bundle: remove
Date: Fri, 10 Jan 2020 17:27:30 +0000
Message-ID: <77452.rc365345719@nixpkgs.nixlore.dev>
In-Reply-To: <77452.patch.1efaa03d95ec@nixpkgs.nixlore.dev>
References: <77452@nixpkgs.nixlore.dev> <77452.patch.1efaa03d95ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77452#discussion_r365345719
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
> @@ -394,7 +391,28 @@ stdenv.mkDerivation rec {
> [...]
> +      Browser differently from the official `tor-browser-bundle-bin` implementation. The official
> +      Tor Browser is not a normal UNIX program and is heavily patched for its use in the Tor Browser
> +      Bundle (which `tor-browser-bundle-bin` package then has to work around for the read-only
> +      /nix/store). Meanwhile, `firefoxPackages.tor-browser` reverts all those patches, allowing
> +      `firefoxPackages.tor-browser` to be used independently of the bundle, and then implements what
> +      `tor-browser-bundle` needs for the bundling using a much simpler patch. See the
> +      longDescription and expression of the `firefoxPackages.tor-browser` package for more info.
> +    '';

This is all about packages that we’re removing, isn’t it? Shouldn’t we drop this?
