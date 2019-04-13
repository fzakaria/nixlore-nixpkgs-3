From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vim-plugins: Added more vim plugins
Date: Sat, 13 Apr 2019 22:22:15 +0000
Message-ID: <56250.rc275134459@nixpkgs.nixlore.dev>
In-Reply-To: <56250.patch.554ee4e6b868@nixpkgs.nixlore.dev>
References: <56250@nixpkgs.nixlore.dev> <56250.patch.554ee4e6b868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56250#discussion_r275134459
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/tabnine/default.nix b/pkgs/development/tools/tabnine/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    else throw "unsupported platform";
> +
> +  src = fetchurl {
> +    url = "https://update.tabnine.com/${version}/${platformString}/TabNine";
> +    sha256 = hashes.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
> +  };
> +
> +  phases = "installPhase";

Don't set phases directly, instead you can use `unpackPhase = "true";` to disable the unpack phase.
