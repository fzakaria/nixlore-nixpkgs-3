From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] percona-xtrabackup: 2.4.9 -> 2.4.12
Date: Sat, 14 Jul 2018 19:34:08 +0000
Message-ID: <43413.rc202523530@nixpkgs.nixlore.dev>
In-Reply-To: <43413.patch.e40a09e3ace4@nixpkgs.nixlore.dev>
References: <43413@nixpkgs.nixlore.dev> <43413.patch.e40a09e3ace4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43413#discussion_r202523530
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4364,6 +4364,7 @@ with pkgs;
>    pepper = callPackage ../tools/admin/salt/pepper { };
>  
>    percona-xtrabackup = callPackage ../tools/backup/percona-xtrabackup {
> +    stdenv = overrideCC stdenv gcc5;

Do we really need to downgrade to gcc5? Fixing the build with gcc7 would be the preferred solution.
