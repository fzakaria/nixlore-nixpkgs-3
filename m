From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] robustirc-bridge: init at 1.8
Date: Tue, 31 Mar 2020 19:56:32 +0000
Message-ID: <83780.rc401176267@nixpkgs.nixlore.dev>
In-Reply-To: <83780.patch.2bd6f0744fe7@nixpkgs.nixlore.dev>
References: <83780@nixpkgs.nixlore.dev> <83780.patch.2bd6f0744fe7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83780#discussion_r401176267
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/irc/robustirc-bridge/default.nix b/pkgs/servers/irc/robustirc-bridge/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {

Could you please switch to `buildGoModule`? Upstream seems to support it - https://github.com/robustirc/bridge/blob/v1.8/go.mod .
