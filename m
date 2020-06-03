From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl88x2bu: init at 2020-03-05
Date: Wed, 03 Jun 2020 05:01:22 +0000
Message-ID: <82032.rc434308797@nixpkgs.nixlore.dev>
In-Reply-To: <82032.patch.2252fc80677c@nixpkgs.nixlore.dev>
References: <82032@nixpkgs.nixlore.dev> <82032.patch.2252fc80677c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82032#discussion_r434308797
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl88x2bu/default.nix b/pkgs/os-specific/linux/rtl88x2bu/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, fetchFromGitHub, kernel, bc }:
> +stdenv.mkDerivation rec {
> +  name = "rtl88x2bu-git-${kernel.version}-${version}";
> +  version = "2020-05-19";

since you're not fetching from an official release, current paradigm is prefix with unstable
```suggestion
  version = "unstable-2020-05-19";
```
