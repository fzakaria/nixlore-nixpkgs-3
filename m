From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: clean up the useXFS option
Date: Mon, 27 Apr 2020 16:26:21 +0000
Message-ID: <86111.rc415961024@nixpkgs.nixlore.dev>
In-Reply-To: <86111.patch.c3be76580f0d@nixpkgs.nixlore.dev>
References: <86111@nixpkgs.nixlore.dev> <86111.patch.c3be76580f0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86111#discussion_r415961024
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -812,4 +812,8 @@ in
>  
>    };
>  
> +  imports = [
> +    (mkRemovedOptionModule ["services" "xserver" "useXFS" ]
> +     "Use services.xserver.fontPath instead of useXFS")
> +  ];

```suggestion
```

This should be moved to the already-present `imports` here:

https://github.com/NixOS/nixpkgs/blob/03f43b02db536eae4c04b8677969ddfa154ab537/nixos/modules/services/x11/xserver.nix#L148
