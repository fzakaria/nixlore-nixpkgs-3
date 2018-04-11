From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-docx: init at 0.8.6
Date: Wed, 11 Apr 2018 05:33:05 +0000
Message-ID: <38722.rc180639385@nixpkgs.nixlore.dev>
In-Reply-To: <38722.patch.cf8046e188ec@nixpkgs.nixlore.dev>
References: <38722@nixpkgs.nixlore.dev> <38722.patch.cf8046e188ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38722#discussion_r180639385
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-docx/default.nix b/pkgs/development/python-modules/python-docx/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +, fetchPypi
> +, lxml
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "python-docx";
> +  version = "0.8.6";
> +  name = "${pname}-${version}";

The `name` attribute is added by `buildPython*` and should therefore be removed.
