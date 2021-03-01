From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: init at 1.5.13
Date: Mon, 01 Mar 2021 11:31:22 +0000
Message-ID: <83434.rc584639067@nixpkgs.nixlore.dev>
In-Reply-To: <83434.rc579672786@nixpkgs.nixlore.dev>
References: <83434@nixpkgs.nixlore.dev> <83434.rc579672786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83434#discussion_r584639067
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cryptomator/default.nix b/pkgs/tools/security/cryptomator/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +  '';
> +
> +  nativeBuildInputs = [ autoPatchelfHook maven makeWrapper wrapGAppsHook jdk ];
> +  buildInputs = [ fuse packer jre glib ];
> +
> +  meta = with lib; {
> +    description = "Free client-side encryption for your cloud files";
> +    homepage = "https://cryptomator.org";

> After all, the first lines of almost all expressions here start with { lib, stdenv, fetchurl, ...} even if there is no explicit guideline mentioning it in the documentation.

This is more intuitive though and AFAIK much more common. And I usually leave this up to the package maintainer as long as it looks reasonable (there are much more important things IMO). And with tools like https://nix-community.github.io/nixpkgs-fmt/ we seem to be transitioning towards one attribute per line.

> It is an unwritten convention, even if the order doesn't matter.

I'm not aware of that convention and we should really document them. IIRC my personal convention is to start with `description`. And https://nixos.org/manual/nixpkgs/unstable/  mixes both "conventions".

> Besides, I argued for this taste and why it is a good advice. Homepage is the most useful information about a piece of software.

IMO this should either be a **documented** convention/guideline/whatever or it shouldn't matter. The reason for that is that otherwise this leads to nitpicking and bikeshedding (no offence).
Especially in this case we really need someone to finally merge this PR (or find important issues) as @bachp's time is also valuable and IMO they shouldn't have to deal with one style nitpick after another (especially if they're based on personal taste).
(No hard feelings but I had to clearly state my opinion here as I'm increasingly concerned that we're unnecessarily annoying/burdening contributors. That's a general problem though and with tools like `nixpkgs-fmt` this might soon be resolved.)
