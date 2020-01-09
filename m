From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pam_gnupg: init at fbd75b7
Date: Thu, 09 Jan 2020 10:00:31 +0000
Message-ID: <77002.rc364650230@nixpkgs.nixlore.dev>
In-Reply-To: <77002.patch.796a6d6cf0a6@nixpkgs.nixlore.dev>
References: <77002@nixpkgs.nixlore.dev> <77002.patch.796a6d6cf0a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77002#discussion_r364650230
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pam_gnupg/default.nix b/pkgs/os-specific/linux/pam_gnupg/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchgit, autoreconfHook, gnupg, pam } :
> +
> +stdenv.mkDerivation rec {
> +  name = "pam_gnupg-fbd75b7";

Use this instead of `name`
```
pname = "pam_gnupg";
version = "unstable-2019-12-06";
```
