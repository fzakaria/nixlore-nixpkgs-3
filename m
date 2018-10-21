From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpuset: init at 1.5.8
Date: Sun, 21 Oct 2018 06:55:00 +0000
Message-ID: <48765.rc226850685@nixpkgs.nixlore.dev>
In-Reply-To: <48765.patch.094105efa10d@nixpkgs.nixlore.dev>
References: <48765@nixpkgs.nixlore.dev> <48765.patch.094105efa10d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48765#discussion_r226850685
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cpuset/default.nix b/pkgs/os-specific/linux/cpuset/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +, fetchgit
> +, python3Packages
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "cpuset";
> +  version = "1.6pre1";
> +  name = "${pname}-${version}";

The `name` attribute is added by `buildPython*` and should therefore be removed.
