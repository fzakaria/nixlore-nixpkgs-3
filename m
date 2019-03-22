From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazelisk: init at 0.0.3
Date: Fri, 22 Mar 2019 05:37:36 +0000
Message-ID: <56867.rc268042235@nixpkgs.nixlore.dev>
In-Reply-To: <56867.patch.4b006ce90951@nixpkgs.nixlore.dev>
References: <56867@nixpkgs.nixlore.dev> <56867.patch.4b006ce90951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56867#discussion_r268042235
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/bazelisk/default.nix b/pkgs/development/tools/bazelisk/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {

Since it has a `go.mod` file you can use `buildGoModule`: https://kalbas.it/2019/03/17/announcing-the-new-golang-infrastructure-buildgomodule/
