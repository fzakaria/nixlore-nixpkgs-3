From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: init at unstable-2018-02-02
Date: Sun, 11 Feb 2018 09:44:35 +0000
Message-ID: <34830.rc167428090@nixpkgs.nixlore.dev>
In-Reply-To: <34830.patch.ac5e4d49906b@nixpkgs.nixlore.dev>
References: <34830@nixpkgs.nixlore.dev> <34830.patch.ac5e4d49906b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34830#discussion_r167428090
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lego/default.nix b/pkgs/tools/admin/lego/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, fetchgit, buildGoPackage }:
> +
> +buildGoPackage rec {
> +  name = "lego-${version}";
> +  version = "0.4.2-pre-${lib.strings.substring 0 7 rev}";
> +  rev = "06a8e7c475c03ef8d4773284ac63357d2810601b";
> +
> +  src = fetchgit {

Can you please use `fetchFromGitHub`
