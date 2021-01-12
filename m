From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whitebophir: init at 1.7.0 (package and service)
Date: Tue, 12 Jan 2021 21:31:39 +0000
Message-ID: <85842.rc556108412@nixpkgs.nixlore.dev>
In-Reply-To: <85842.rc556085112@nixpkgs.nixlore.dev>
References: <85842@nixpkgs.nixlore.dev> <85842.rc556085112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85842#discussion_r556108412
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/whitebophir/node-packages.nix b/pkgs/servers/web-apps/whitebophir/node-packages.nix
> @@ -0,0 +1,17 @@
> [...]
> +
> +{pkgs ? import <nixpkgs> {
> +    inherit system;
> +  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs-12_x"}:
> +
> +let
> +  nodeEnv = import ../../../development/node-packages/node-env.nix {
> +    inherit (pkgs) stdenv python2 utillinux runCommand writeTextFile;

Ah, I see. I wasn't quite able to pinpoint the source of that error. Will fix this in the imminent force-push.
