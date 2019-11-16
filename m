From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-containers: allow writable api fs
Date: Sat, 16 Nov 2019 09:28:28 +0000
Message-ID: <73467.rc347084246@nixpkgs.nixlore.dev>
In-Reply-To: <73467.patch.a0c869b505fe@nixpkgs.nixlore.dev>
References: <73467@nixpkgs.nixlore.dev> <73467.patch.a0c869b505fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73467#discussion_r347084246
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -564,6 +570,18 @@ in
>                '';
>              };
>  
> +            writableAPIVFS = mkOption {
> +              type = with types; either bool str;

Tip: you don't need the assertion above if you use types.enum here instead of str.
