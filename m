From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runescape-launcher: init at 2.2.4, fixes #30582
Date: Thu, 16 Nov 2017 20:37:18 +0000
Message-ID: <31075.rc151530356@nixpkgs.nixlore.dev>
In-Reply-To: <31075.rc148471883@nixpkgs.nixlore.dev>
References: <31075@nixpkgs.nixlore.dev> <31075.rc148471883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31075#discussion_r151530356
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/runescape-launcher/wrapper.nix b/pkgs/games/runescape-launcher/wrapper.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, buildFHSUserEnv, runescape-launcher-runtime }:

There isn't any kind of support for comfortable overriding in `buildFHSUserEnv` now. In theory we could add `overrides` argument akin to `haskell.packages` one.
