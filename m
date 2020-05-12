From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nginx: use sandboxing mode
Date: Tue, 12 May 2020 16:43:49 +0000
Message-ID: <85567.rc423880442@nixpkgs.nixlore.dev>
In-Reply-To: <85567.rc423768923@nixpkgs.nixlore.dev>
References: <85567@nixpkgs.nixlore.dev> <85567.rc423768923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85567#discussion_r423880442
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -463,6 +463,14 @@ in
>          '';
>        };
>  
> +      enableSandbox = mkOption {
> +        default = false;

No. Just keep it as it is right now and once we gained some confidence and feedback, we change it to true or remove the option completely.
