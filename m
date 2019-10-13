From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Increase the system user id range
Date: Sun, 13 Oct 2019 01:43:23 +0000
Message-ID: <65698.rc334259336@nixpkgs.nixlore.dev>
In-Reply-To: <65698.patch.23d920c8f0d8@nixpkgs.nixlore.dev>
References: <65698@nixpkgs.nixlore.dev> <65698.patch.23d920c8f0d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65698#discussion_r334259336
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -83,8 +83,8 @@ stdenv.mkDerivation rec {
>      "-Dldconfig=false"
>      "-Dsmack=true"
>      "-Db_pie=true"
> -    "-Dsystem-uid-max=499" #TODO: debug why awking around in /etc/login.defs doesn't work
> -    "-Dsystem-gid-max=499"
> +    "-Dsystem-uid-max=999" #TODO: debug why awking around in /etc/login.defs doesn't work

Do you understand what this `TODO` is about?
