From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode,vscode-insiders: fix insiders build
Date: Tue, 04 Dec 2018 21:53:04 +0000
Message-ID: <49716.rc238853797@nixpkgs.nixlore.dev>
In-Reply-To: <49716.rc238826924@nixpkgs.nixlore.dev>
References: <49716@nixpkgs.nixlore.dev> <49716.rc238826924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49716#discussion_r238853797
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/with-extensions.nix b/pkgs/applications/editors/vscode/with-extensions.nix
> @@ -51,12 +51,10 @@ let
> [...]
>    };
>  
> -  wrappedExeName = "code";
> -  exeName = wrappedExeName;
> -
> -  wrapperExeFile = writeScript "${exeName}" ''
> +  inherit (vscode) executableName;
> +  wrapperExeFile = writeScript "${executableName}" ''

Done, I think I did it correctly.
