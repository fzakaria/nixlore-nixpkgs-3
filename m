From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pythonPackages.nevergrad: init at 0.3.2
Date: Thu, 26 Mar 2020 19:21:18 +0000
Message-ID: <80424.rc398832226@nixpkgs.nixlore.dev>
In-Reply-To: <80424.patch.0455d160a3f5@nixpkgs.nixlore.dev>
References: <80424@nixpkgs.nixlore.dev> <80424.patch.0455d160a3f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80424#discussion_r398832226
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nevergrad/default.nix b/pkgs/development/python-modules/nevergrad/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "nevergrad";
> +  version = "0.3.2";
> +  disabled = !isPy3k;
> +
> +  src = fetchFromGitHub {
> +    owner = "facebookresearch";
> +    repo = "nevergrad";

You could do ``repo = pname`` here but also fine as is.
