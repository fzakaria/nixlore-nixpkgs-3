From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: Fix stuck login command
Date: Tue, 29 Dec 2020 04:37:28 +0000
Message-ID: <82009.rc549564999@nixpkgs.nixlore.dev>
In-Reply-To: <82009.patch.c8a3843f9321@nixpkgs.nixlore.dev>
References: <82009@nixpkgs.nixlore.dev> <82009.patch.c8a3843f9321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82009#discussion_r549564999
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argocd/default.nix b/pkgs/applications/networking/cluster/argocd/default.nix
> @@ -16,7 +16,7 @@ buildGoModule rec {
>  
>    nativeBuildInputs = [ packr ];
>  
> -  patches = [ ./use-go-module.patch ];
> +  patches = [ ./use-go-module.patch ./fix-login-cmd.patch ];
>  
>    buildFlagsArray = ''
>       -ldflags=

```suggestion
     -ldflags=
      -s
      -w
```
