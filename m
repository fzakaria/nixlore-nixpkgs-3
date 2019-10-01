From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.qds_sdk: init at 1.12.0
Date: Tue, 01 Oct 2019 13:44:34 +0000
Message-ID: <70055.rc330065091@nixpkgs.nixlore.dev>
In-Reply-To: <70055.patch.f2a1d489898e@nixpkgs.nixlore.dev>
References: <70055@nixpkgs.nixlore.dev> <70055.patch.f2a1d489898e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70055#discussion_r330065091
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qds_sdk/default.nix b/pkgs/development/python-modules/qds_sdk/default.nix
> @@ -0,0 +1,43 @@
> [...]
> + urllib3 }:
> +
> +buildPythonPackage rec {
> +  pname = "qds_sdk";
> +  version = "1.12.0";
> +
> +  # pypi does not contain tests, using github sources instead
> +  src = fetchgit {

Please use `fetchFromGitHub` instead of `fetchgit`
