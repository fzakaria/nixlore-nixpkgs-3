From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runescape-launcher: init at 2.2.4, fixes #30582
Date: Thu, 02 Nov 2017 08:59:28 +0000
Message-ID: <31075.rc148471883@nixpkgs.nixlore.dev>
In-Reply-To: <31075.patch.66c373e0d93a@nixpkgs.nixlore.dev>
References: <31075@nixpkgs.nixlore.dev> <31075.patch.66c373e0d93a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31075#discussion_r148471883
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/runescape-launcher/wrapper.nix b/pkgs/games/runescape-launcher/wrapper.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, buildFHSUserEnv, runescape-launcher-runtime }:

Please require package individually here instead of using `pkgs`. Otherwise users cannot use `override` properly.
