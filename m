From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers/auto: remove
Date: Mon, 27 Jan 2020 01:40:36 +0000
Message-ID: <78583.rc371045274@nixpkgs.nixlore.dev>
In-Reply-To: <78583.patch.c95612a5a2d4@nixpkgs.nixlore.dev>
References: <78583@nixpkgs.nixlore.dev> <78583.patch.c95612a5a2d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78583#discussion_r371045274
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/common/x11.nix b/nixos/tests/common/x11.nix
> @@ -1,9 +1,14 @@
>  { lib, ... }:
>  
> -{ services.xserver.enable = true;
> +{
> +  imports = [
> +    ./auto.nix

This is better than before but I would much rather do something like

```nix
imports = [
  (import ./common/auto-login.nix { user = "alice"; })
];
```

at each individual modules.

But it would not be idiomatic and I am not sure if it would not affect the performance negatively.
