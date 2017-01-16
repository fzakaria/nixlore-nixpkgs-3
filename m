From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] /bin/sh -> ${stdenv.shell}
Date: Mon, 16 Jan 2017 01:04:23 +0000
Message-ID: <21905.rc96153597@nixpkgs.nixlore.dev>
In-Reply-To: <21905.rc96142921@nixpkgs.nixlore.dev>
References: <21905@nixpkgs.nixlore.dev> <21905.rc96142921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21905#discussion_r96153597
X-GitHub-Login: aszlig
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

Yes, this is deliberate, because this is within a VM and within a cygwin shell and there is no access to the store.
