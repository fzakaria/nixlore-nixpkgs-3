From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode,vscode-insiders: fix insiders build
Date: Tue, 04 Dec 2018 20:31:46 +0000
Message-ID: <49716.rc238826924@nixpkgs.nixlore.dev>
In-Reply-To: <49716.patch.d41e868e02b1@nixpkgs.nixlore.dev>
References: <49716@nixpkgs.nixlore.dev> <49716.patch.d41e868e02b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49716#discussion_r238826924
X-GitHub-Login: veprbl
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

I think this can be refactored to use `makeWrapper`. This is just an idea in case somebody cares to implement.
