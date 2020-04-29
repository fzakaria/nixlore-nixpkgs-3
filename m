From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helmsman: init at 3.3.0
Date: Wed, 29 Apr 2020 17:46:04 +0000
Message-ID: <86328.rc417498089@nixpkgs.nixlore.dev>
In-Reply-To: <86328.patch.2f498860b56f@nixpkgs.nixlore.dev>
References: <86328@nixpkgs.nixlore.dev> <86328.patch.2f498860b56f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86328#discussion_r417498089
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helmsman/default.nix b/pkgs/applications/networking/cluster/helmsman/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, buildGoModule, fetchFromGitHub, ... }:
> +
> +let version = "3.3.0"; in

This is somewhat unusual. You can add `rec` after `buildGoModule` and replace the `inherit` with a `version` definition.
