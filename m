From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] turtl-server: init at 2018-11-05
Date: Thu, 15 Nov 2018 23:24:38 +0000
Message-ID: <50409.rc234045301@nixpkgs.nixlore.dev>
In-Reply-To: <50409.patch.ec604d60c69f@nixpkgs.nixlore.dev>
References: <50409@nixpkgs.nixlore.dev> <50409.patch.ec604d60c69f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50409#discussion_r234045301
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/turtl-server/default.nix b/pkgs/servers/turtl-server/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  fetchFromGitHub,
> +  makeWrapper,
> +  pkgs ? import <nixpkgs> {
> +    inherit system;
> +  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs-8_x"}:
> +
> +let
> +  nodePackages = import ./node.nix {

Can you try to put this into `pkgs/development/node-packages/node-packages-v8.json` so we can share its dependencies with the other node packages?
