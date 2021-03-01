From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: init at 1.5.13
Date: Mon, 01 Mar 2021 00:00:36 +0000
Message-ID: <83434.rc584384949@nixpkgs.nixlore.dev>
In-Reply-To: <83434.rc579672786@nixpkgs.nixlore.dev>
References: <83434@nixpkgs.nixlore.dev> <83434.rc579672786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83434#discussion_r584384949
X-GitHub-Login: AndersonTorres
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

Technically the order in a set doesn't matter, but this is not a "compiler is not complaining" issue.
After all, the first lines of almost all expressions here start with `{ lib, stdenv, fetchurl, ...}` even if there is no explicit guideline mentioning it in the documentation. It is an unwritten convention, even if the order doesn't matter.

Besides, I argued for this taste and why it is a good advice. Homepage is the most useful information about a piece of software.

On the other hand, I concede I could write it as a suggestion, not in a so impositive tone.
