From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-crypt: allow any platform
Date: Wed, 21 Sep 2016 15:13:34 +0000
Message-ID: <18811.rc79857832@nixpkgs.nixlore.dev>
In-Reply-To: <18811.patch.5d0117e2c406@nixpkgs.nixlore.dev>
References: <18811@nixpkgs.nixlore.dev> <18811.patch.5d0117e2c406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18811#discussion_r79857832
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-crypt/default.nix b/pkgs/applications/version-management/git-and-tools/git-crypt/default.nix
> @@ -37,7 +37,6 @@ stdenv.mkDerivation rec {
>      license = licenses.gpl3;
>      version = "0.5.0";
>      maintainers = [ maintainers.dochang ];
> -    platforms = platforms.linux;

Instead do `platforms = platforms.unix` or even `platforms.all`.
