From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wmutils-opt: init at v1.0
Date: Mon, 30 Jan 2017 19:41:57 +0000
Message-ID: <22281.rc98523507@nixpkgs.nixlore.dev>
In-Reply-To: <22281.patch.f6e2772cd303@nixpkgs.nixlore.dev>
References: <22281@nixpkgs.nixlore.dev> <22281.patch.f6e2772cd303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22281#discussion_r98523507
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/wmutils-opt/default.nix b/pkgs/tools/X11/wmutils-opt/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, fetchurl, libxcb }:
> +
> +stdenv.mkDerivation rec {
> +  name = "wmutils-opt-${version}";
> +  version = "1.0";
> +
> +  src = fetchurl {

You could use `fetchFromGitHub` as a shortcut:
```nix
fetchFromGitHub {
  owner = "wmutils";
  repo = "opt";
  rev = "v${version}";
  sha256 = "0mfhpja2l592i2a3j2l0lg65jhsdw1b57jnv2l0759ngpl4v82zk";
}
