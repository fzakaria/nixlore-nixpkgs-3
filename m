From: "uralbash" <uralbash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.5.1 -> 1.6.1
Date: Tue, 29 Nov 2016 10:31:34 +0000
Message-ID: <19551.rc89981680@nixpkgs.nixlore.dev>
In-Reply-To: <19551.rc83468555@nixpkgs.nixlore.dev>
References: <19551@nixpkgs.nixlore.dev> <19551.rc83468555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19551#discussion_r89981680
X-GitHub-Login: uralbash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/default.nix b/pkgs/applications/editors/vscode/default.nix
> @@ -32,15 +33,18 @@ in
> [...]
>        categories = "GNOME;GTK;Utility;TextEditor;Development;";
>      };
>  
>      buildInputs = if stdenv.system == "x86_64-darwin"
> -      then [ unzip ]
> -      else [ ];
> +      then [ unzip makeWrapper libXScrnSaver ]
> +      else [ makeWrapper libXScrnSaver ];

@NeQuissimus I don't know very well nixexpr lang, could you show me how to do it outside ``if`` block.
