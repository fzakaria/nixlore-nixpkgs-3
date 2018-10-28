From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easysnap: init at 2018-10-28
Date: Sun, 28 Oct 2018 20:12:49 +0000
Message-ID: <49347.rc228763173@nixpkgs.nixlore.dev>
In-Reply-To: <49347.patch.df51c5ef808d@nixpkgs.nixlore.dev>
References: <49347@nixpkgs.nixlore.dev> <49347.patch.df51c5ef808d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49347#discussion_r228763173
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

Perhaps you should put the `version` into the `name`. Therefore you should add `rec` after `mkDerivation` in the line above.

```suggestion
  name = "easysnap-${version}";
```
