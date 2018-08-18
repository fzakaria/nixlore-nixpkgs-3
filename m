From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: Wrap with GAppsHook
Date: Sat, 18 Aug 2018 16:35:27 +0000
Message-ID: <45289.rc211080507@nixpkgs.nixlore.dev>
In-Reply-To: <45289.patch.8f8de780135a@nixpkgs.nixlore.dev>
References: <45289@nixpkgs.nixlore.dev> <45289.patch.8f8de780135a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45289#discussion_r211080507
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/default.nix b/pkgs/applications/editors/vscode/default.nix
> @@ -50,7 +50,7 @@ in
>  
>      buildInputs = if stdenv.system == "x86_64-darwin"
>        then [ unzip makeWrapper libXScrnSaver libsecret ]
> -      else [ makeWrapper libXScrnSaver libxkbfile libsecret ];
> +      else [ makeWrapper wrapGAppsHook libXScrnSaver libxkbfile libsecret ];

Why is makeWrapper in the list? To me it looks like it could be removed.
