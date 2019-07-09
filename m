From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/graylog: minor fixes, add test
Date: Tue, 09 Jul 2019 21:19:22 +0000
Message-ID: <64463.rc301798895@nixpkgs.nixlore.dev>
In-Reply-To: <64463.patch.60ed1f425b3d@nixpkgs.nixlore.dev>
References: <64463@nixpkgs.nixlore.dev> <64463.patch.60ed1f425b3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64463#discussion_r301798895
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/systemd-journal2gelf/default.nix b/pkgs/tools/system/systemd-journal2gelf/default.nix
> @@ -1,19 +1,17 @@
> -{ stdenv, buildGoPackage, fetchFromGitHub }:
> +{ stdenv, buildGoModule, fetchFromGitHub }:
>  
> -buildGoPackage rec {
> +buildGoModule rec {
>    name = "SystemdJournal2Gelf-${version}";

```suggestion
  pname = "SystemdJournal2Gelf-unstable";
```

because the version is not a release, but a random commit. Also `pname`!
