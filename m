From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix some GHC dependencies on iOS
Date: Wed, 16 May 2018 18:29:10 +0000
Message-ID: <40393.rc188727810@nixpkgs.nixlore.dev>
In-Reply-To: <40393.rc188723414@nixpkgs.nixlore.dev>
References: <40393@nixpkgs.nixlore.dev> <40393.rc188723414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40393#discussion_r188727810
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default-v6.nix b/pkgs/development/node-packages/default-v6.nix
> @@ -59,6 +59,7 @@ nodePackages // {
>  
>    ios-deploy = nodePackages.ios-deploy.override (oldAttrs: {
>      preRebuild = ''
> +      LD=$CC

Done
