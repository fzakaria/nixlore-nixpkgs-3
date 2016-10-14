From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.5.1 -> 1.6.1
Date: Fri, 14 Oct 2016 17:43:42 +0000
Message-ID: <19551.rc83468555@nixpkgs.nixlore.dev>
In-Reply-To: <19551.patch.8df9632a25bd@nixpkgs.nixlore.dev>
References: <19551@nixpkgs.nixlore.dev> <19551.patch.8df9632a25bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19551#discussion_r83468555
X-GitHub-Login: NeQuissimus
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

Could you not add a `++ [ makeWrapper libXScrnSaver]` outside the `if` block?!
