From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ArchiSteamFarm: init at 4.2.0.6
Date: Tue, 19 May 2020 18:23:47 +0000
Message-ID: <86219.rc427509864@nixpkgs.nixlore.dev>
In-Reply-To: <86219@nixpkgs.nixlore.dev>
References: <86219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86219#discussion_r427509864
X-GitHub-Login: veprbl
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

Did you try our native framework?
https://github.com/NixOS/nixpkgs/blob/519519b6fcf0d23d1abd67ec43ec7548dc893cc0/doc/languages-frameworks/dotnet.section.md
