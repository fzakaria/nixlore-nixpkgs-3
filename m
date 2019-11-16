From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-containers: allow writable api fs
Date: Sat, 16 Nov 2019 13:19:32 +0000
Message-ID: <73467.rc347091296@nixpkgs.nixlore.dev>
In-Reply-To: <73467.rc347086932@nixpkgs.nixlore.dev>
References: <73467@nixpkgs.nixlore.dev> <73467.rc347086932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73467#discussion_r347091296
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -564,6 +570,18 @@ in
>                '';
>              };
>  
> +            writableAPIVFS = mkOption {

good question :grinning:, but I think that in this case it really is the `API_VFS` that is being made writable as none of the other `SYSTEMD_NSPAWN` environment variables have `API` in them.
