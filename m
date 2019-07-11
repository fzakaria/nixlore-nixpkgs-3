From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cordless: init at 2019-06-13
Date: Thu, 11 Jul 2019 10:13:16 +0000
Message-ID: <64609.rc302467271@nixpkgs.nixlore.dev>
In-Reply-To: <64609.rc302395212@nixpkgs.nixlore.dev>
References: <64609@nixpkgs.nixlore.dev> <64609.rc302395212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64609#discussion_r302467271
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/cordless/default.nix b/pkgs/applications/networking/instant-messengers/cordless/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, buildGoModule, fetchurl }:
> +
> +buildGoModule rec {
> +  name = "cordless-${version}";

To elaborate on this, by setting `pname = "cordless";` you can omit the `name = "cordless-${version}";` declaration as this is already implie set elsewhere for derivations.
