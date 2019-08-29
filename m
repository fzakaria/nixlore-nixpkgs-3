From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Update: meguca, quicktemplate, statik, hydron -> Convert to buildGoModule
Date: Thu, 29 Aug 2019 15:30:43 +0000
Message-ID: <67666.rc319135119@nixpkgs.nixlore.dev>
In-Reply-To: <67666.rc318871047@nixpkgs.nixlore.dev>
References: <67666@nixpkgs.nixlore.dev> <67666.rc318871047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67666#discussion_r319135119
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/meguca.nix b/nixos/modules/services/web-servers/meguca.nix
> @@ -28,68 +28,122 @@ in with lib; {
> [...]
> +      example = "/home/okina/meguca/keys/server-config";
> +      description = "Meguca server configuration JSON file.";
>      };
>  
>      videoPaths = mkOption {
>        type = types.listOf types.path;
> -      default = [];
> +      default = [ ];

I think that resolves this, sorry if I'm wrong.
