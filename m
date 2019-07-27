From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k9s: Init at 0.7.13
Date: Sat, 27 Jul 2019 02:01:21 +0000
Message-ID: <65432.rc307949123@nixpkgs.nixlore.dev>
In-Reply-To: <65432.rc307938125@nixpkgs.nixlore.dev>
References: <65432@nixpkgs.nixlore.dev> <65432.rc307938125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65432#discussion_r307949123
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k9s/default.nix b/pkgs/applications/networking/cluster/k9s/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  name = "kubernetes-k9s-${version}";

As per the [19.03 release notes][1]:
> `stdenv.mkDerivation` may now be passed `pname` and `version` attributes instead of `name`, and will now automatically construct the package name by joining them with a dash.

[1]: https://nixos.org/nixos/manual/release-notes.html#sec-release-19.03-notable-changes
