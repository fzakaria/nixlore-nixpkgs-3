From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashplotlib: init at 2017-10-11
Date: Thu, 17 May 2018 16:33:12 +0000
Message-ID: <40685.rc189023466@nixpkgs.nixlore.dev>
In-Reply-To: <40685.patch.7a20bf0016d6@nixpkgs.nixlore.dev>
References: <40685@nixpkgs.nixlore.dev> <40685.patch.7a20bf0016d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40685#discussion_r189023466
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bashplotlib/default.nix b/pkgs/tools/misc/bashplotlib/default.nix
> @@ -0,0 +1,20 @@
> +{ stdenv, pythonPackages, fetchFromGitHub }:
> +
> +pythonPackages.buildPythonApplication rec {
> +  name = "bashplotlib-${version}";

The `name` attribute is added by `buildPython*` and should therefore be removed. Just add pname and version
