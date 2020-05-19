From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ArchiSteamFarm: init at 4.2.0.6
Date: Tue, 19 May 2020 19:05:58 +0000
Message-ID: <86219.rc427534638@nixpkgs.nixlore.dev>
In-Reply-To: <86219.rc427509864@nixpkgs.nixlore.dev>
References: <86219@nixpkgs.nixlore.dev> <86219.rc427509864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86219#discussion_r427534638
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

@veprbl By looking at the link you kindly provided - generic package is not a way - it requires to use latest framework available. I've tried this, and there was an eror that dotnet package in nixpkgs is too old to run asf.
By wrapping dll from linux package that way it works, but I'm not sure will we always match the required .net version?
