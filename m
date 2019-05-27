From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exodus: init at 19.5.24
Date: Mon, 27 May 2019 09:39:11 +0000
Message-ID: <62111.rc287720568@nixpkgs.nixlore.dev>
In-Reply-To: <62111.patch.e84996118026@nixpkgs.nixlore.dev>
References: <62111@nixpkgs.nixlore.dev> <62111.patch.e84996118026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62111#discussion_r287720568
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/exodus/default.nix b/pkgs/applications/altcoins/exodus/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://exodusbin.azureedge.net/releases/${pname}-linux-x64-${version}.zip";
> +    sha256 = "1yx296i525qmpqh8f2vax7igffg826nr8cyq1l0if35374bdsqdw";
> +  };
> +
> +  sourceRoot = ".";
> +  unpackCmd = ''${unzip}/bin/unzip "$src" -x "Exodus*/lib*so"'';

Seems odd to use a multiline string with 1 line but I guess this removes the need to escape the quotations
