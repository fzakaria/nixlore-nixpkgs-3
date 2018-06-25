From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init targetcli and dependencies for lio iscsi target management
Date: Mon, 25 Jun 2018 07:15:43 +0000
Message-ID: <42543.rc197697827@nixpkgs.nixlore.dev>
In-Reply-To: <42543.patch.589641b31f57@nixpkgs.nixlore.dev>
References: <42543@nixpkgs.nixlore.dev> <42543.patch.589641b31f57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42543#discussion_r197697827
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/targetcli/default.nix b/pkgs/os-specific/linux/targetcli/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, python, fetchFromGitHub }:
> +
> +python.pkgs.buildPythonApplication rec {
> +  baseName = "targetcli";
> +  version = "2.1.fb48";
> +  name = "${baseName}-${version}";

The `name` attribute is added by `buildPython*` and should therefore be removed.
