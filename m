From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easysnap: init at 2018-10-28
Date: Sun, 28 Oct 2018 20:10:20 +0000
Message-ID: <49347.rc228763086@nixpkgs.nixlore.dev>
In-Reply-To: <49347.patch.df51c5ef808d@nixpkgs.nixlore.dev>
References: <49347@nixpkgs.nixlore.dev> <49347.patch.df51c5ef808d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49347#discussion_r228763086
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/easysnap/default.nix b/pkgs/tools/backup/easysnap/default.nix
> @@ -0,0 +1,31 @@
> +{stdenv, fetchFromGitHub, zfs }:
> +
> +stdenv.mkDerivation {
> +  name = "easysnap";
> +  version = "2018-10-28";

Based on the [package naming](https://nixos.org/nixpkgs/manual/#sec-package-naming) guidelines the `version` should start with `unstable-`.

```suggestion
  version = "unstable-2018-10-28";
```
