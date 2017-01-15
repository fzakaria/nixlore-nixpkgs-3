From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] /bin/sh -> ${stdenv.shell}
Date: Sun, 15 Jan 2017 17:32:01 +0000
Message-ID: <21905.rc96142921@nixpkgs.nixlore.dev>
In-Reply-To: <21905.patch.00312e1badf8@nixpkgs.nixlore.dev>
References: <21905@nixpkgs.nixlore.dev> <21905.patch.00312e1badf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21905#discussion_r96142921
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/windows/default.nix b/pkgs/build-support/vm/windows/default.nix
> @@ -22,7 +22,7 @@ in {
>    runInWindowsVM = drv: let
>      newDrv = drv.override {
>        stdenv = drv.stdenv.override {
> -        shell = "/bin/sh";
> +        shell = "${stdenv.shell}";

This one looks a bit odd to me, are you sure it is not deliberately using `/bin/sh` here?
