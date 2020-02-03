From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asus-wmi-sensors: init at 0.0.1
Date: Mon, 03 Feb 2020 17:51:27 +0000
Message-ID: <75885.rc374247619@nixpkgs.nixlore.dev>
In-Reply-To: <75885.patch.a1cc2796302e@nixpkgs.nixlore.dev>
References: <75885@nixpkgs.nixlore.dev> <75885.patch.a1cc2796302e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75885#discussion_r374247619
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/asus-wmi-sensors/default.nix b/pkgs/os-specific/linux/asus-wmi-sensors/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, fetchFromGitHub, kernel }:
> +
> +stdenv.mkDerivation rec {
> +  name = "asus-wmi-sensors-${version}-${kernel.version}";
> +  version = "0.0.1";

since you're collecting from an unofficial revision rather than release
```suggestion
  version = "unstable-2019-11-07";
```
