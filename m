From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linux-testing-bcachefs: init at 87a9a6e
Date: Tue, 09 May 2017 08:28:43 +0000
Message-ID: <25603.rc115433558@nixpkgs.nixlore.dev>
In-Reply-To: <25603.rc115317843@nixpkgs.nixlore.dev>
References: <25603@nixpkgs.nixlore.dev> <25603.rc115317843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25603#discussion_r115433558
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchgit, perl, buildLinux, ... } @ args:
> +
> +import ./generic.nix (args // rec {
> +  version = "4.11-git";

because bcachefs has no stable release yet. they are working to get it merged upstream but until then i want to have this kernel package to test and help finding bugs.

>Bcachefs can currently be considered beta quality.

http://bcachefs.org/
