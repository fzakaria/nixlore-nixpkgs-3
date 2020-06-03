From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl88x2bu: init at 2020-03-05
Date: Wed, 03 Jun 2020 18:53:13 +0000
Message-ID: <82032.rc434783980@nixpkgs.nixlore.dev>
In-Reply-To: <82032.patch.2252fc80677c@nixpkgs.nixlore.dev>
References: <82032@nixpkgs.nixlore.dev> <82032.patch.2252fc80677c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82032#discussion_r434783980
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl88x2bu/default.nix b/pkgs/os-specific/linux/rtl88x2bu/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, fetchFromGitHub, kernel, bc }:
> +
> +stdenv.mkDerivation rec {
> +  name = "rtl88x2bu-git-${kernel.version}-${version}";

didn't notice this earlier, git checkout is denoted by "unstable-YYYY-MM-DD"
```suggestion
  name = "rtl88x2bu-${kernel.version}-${version}";
```
