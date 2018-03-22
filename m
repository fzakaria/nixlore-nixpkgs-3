From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] sasview: init at 4.1.2
Date: Thu, 22 Mar 2018 06:31:51 +0000
Message-ID: <36852.rc176318891@nixpkgs.nixlore.dev>
In-Reply-To: <36852.patch.392def733b61@nixpkgs.nixlore.dev>
References: <36852@nixpkgs.nixlore.dev> <36852.patch.392def733b61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36852#discussion_r176318891
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/sasview/default.nix b/pkgs/applications/science/misc/sasview/default.nix
> @@ -0,0 +1,45 @@
> +{lib, fetchgit, gcc, python}:
> +
> +python.pkgs.buildPythonApplication rec {
> +  name = "sasview-${version}";

The `name` attribute is added by `buildPython*` and should therefore be removed. Instead use `pname` for just the name.
