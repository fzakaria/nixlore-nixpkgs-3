From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imgproxy: init at 2.8.1
Date: Fri, 10 Jan 2020 22:33:05 +0000
Message-ID: <77469.rc365457034@nixpkgs.nixlore.dev>
In-Reply-To: <77469.patch.d13bf9a14fba@nixpkgs.nixlore.dev>
References: <77469@nixpkgs.nixlore.dev> <77469.patch.d13bf9a14fba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77469#discussion_r365457034
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/imgproxy/default.nix b/pkgs/servers/imgproxy/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, buildGoModule, fetchFromGitHub, pkg-config, vips, gobject-introspection }:
> +
> +buildGoModule rec {
> +  version = "2.8.1";

Woops, forgot this one: Please move `pname` above `version`.
