From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-remote: init at 57a18163783d3d0cb199ad93bcc788c864ec4140
Date: Thu, 21 Mar 2019 20:29:20 +0000
Message-ID: <55187.rc267943937@nixpkgs.nixlore.dev>
In-Reply-To: <55187.patch.7dc1beaffc02@nixpkgs.nixlore.dev>
References: <55187@nixpkgs.nixlore.dev> <55187.patch.7dc1beaffc02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55187#discussion_r267943937
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/bazel-remote/default.nix b/pkgs/servers/bazel-remote/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchFromGitHub, buildGoPackage }:
> +
> +buildGoPackage {

Please use the new [`buildGoModule`](https://kalbas.it/2019/03/17/announcing-the-new-golang-infrastructure-buildgomodule/) instead of buildGoPackage.
