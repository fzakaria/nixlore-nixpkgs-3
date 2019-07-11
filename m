From: "Bios-Marcel" <Bios-Marcel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cordless: init at 2019-06-13
Date: Thu, 11 Jul 2019 10:16:34 +0000
Message-ID: <64609.rc302468437@nixpkgs.nixlore.dev>
In-Reply-To: <64609.rc302395313@nixpkgs.nixlore.dev>
References: <64609@nixpkgs.nixlore.dev> <64609.rc302395313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64609#discussion_r302468437
X-GitHub-Login: Bios-Marcel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/cordless/default.nix b/pkgs/applications/networking/instant-messengers/cordless/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, buildGoModule, fetchurl }:
> +
> +buildGoModule rec {
> +  name = "cordless-${version}";
> +  version = "2019-06-13";
> +
> +  src = fetchurl {

Ah I see, so it caches parts that are the same instead of the whole tarball, which would be useless.
