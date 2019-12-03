From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: spectral-cube: 0.4.4 -> 0.4.5
Date: Tue, 03 Dec 2019 09:49:47 +0000
Message-ID: <74826.rc353075758@nixpkgs.nixlore.dev>
In-Reply-To: <74826.patch.efd657fb8982@nixpkgs.nixlore.dev>
References: <74826@nixpkgs.nixlore.dev> <74826.patch.efd657fb8982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74826#discussion_r353075758
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spectral-cube/default.nix b/pkgs/development/python-modules/spectral-cube/default.nix
> @@ -10,11 +10,14 @@
> [...]
> -    sha256 = "9051ede204b1e25b6358b5e0e573b624ec0e208c24eb03a7ed4925b745c93b5e";
> +  version = "0.4.5";
> +
> +  # Fetch from GitHub instead of PyPi, as 0.4.5 isn't available in PyPi
> +  src = fetchFromGitHub {
> +    owner = "radio-astro-tools";
> +    repo = pname;
> +    rev = "v" + version;

nitpick
```suggestion
    rev = "v${version}";
```
