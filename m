From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] systemd: 243.7 -> 245
Date: Fri, 17 Apr 2020 21:11:31 +0000
Message-ID: <85334.rc410472061@nixpkgs.nixlore.dev>
In-Reply-To: <85334.patch.b3f14109a8fa@nixpkgs.nixlore.dev>
References: <85334@nixpkgs.nixlore.dev> <85334.patch.b3f14109a8fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85334#discussion_r410472061
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -83,8 +109,10 @@ in stdenv.mkDerivation {
>      "-Dtests=false"
>      "-Dimportd=true"
>      "-Dlz4=true"
> +    "-Dhomed=false"

Can't we either make this configurable with a package option or add e.g. a `systemd-experimental`-package? I guess that enabling those features in e.g. the local `systemd` might be helpful when testing those new features (we should note in the docs however that we don't support `homed` and `portabled` atm and whoever uses this should expect things to break).
