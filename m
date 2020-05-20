From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ArchiSteamFarm: init at 4.2.0.6
Date: Wed, 20 May 2020 06:30:58 +0000
Message-ID: <86219.rc427770248@nixpkgs.nixlore.dev>
In-Reply-To: <86219.rc427509864@nixpkgs.nixlore.dev>
References: <86219@nixpkgs.nixlore.dev> <86219.rc427509864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86219#discussion_r427770248
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/asf/default.nix b/pkgs/applications/misc/asf/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    };
> +    aarch64-linux = fetchurl {
> +      url = "https://github.com/JustArchiNET/ArchiSteamFarm/releases/download/${version}/ASF-linux-arm64.zip";
> +      sha256 = "0hg2g4i8sj3fxqfy4imz1iarby1d9f8dh59j266lbbdf2vfz2cml";
> +    };
> +  }.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");
> +
> +  nativeBuildInputs = [ unzip makeWrapper autoPatchelfHook ];

@veprbl For the ease of maintenance I would prefer to go all binary until there is a decent dotnet packaging infrastructure. There was already a story where we went from sources to binary for electron/npm software exactly because of the lack of a proper infrastructure, it just started to give troubles: https://github.com/NixOS/nixpkgs/pull/76618
