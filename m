From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode: fix rpath for native modules
Date: Sat, 22 Dec 2018 16:18:49 +0000
Message-ID: <52419.rc243740535@nixpkgs.nixlore.dev>
In-Reply-To: <52419.patch.351306304935@nixpkgs.nixlore.dev>
References: <52419@nixpkgs.nixlore.dev> <52419.patch.351306304935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52419#discussion_r243740535
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/default.nix b/pkgs/applications/editors/vscode/default.nix
> @@ -53,9 +44,20 @@ in
>        categories = "GNOME;GTK;Utility;TextEditor;Development;";
>      };
>  
> -    buildInputs = if stdenv.hostPlatform.system == "x86_64-darwin"
> -      then [ unzip libXScrnSaver libsecret ]
> -      else [ wrapGAppsHook libXScrnSaver libxkbfile libsecret ];
> +    buildInputs = (if stdenv.hostPlatform.system == "x86_64-darwin"

Same as `stdenv.isDarwin`.
