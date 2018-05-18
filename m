From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh: custom config key types
Date: Fri, 18 May 2018 10:52:21 +0000
Message-ID: <40686.rc189232450@nixpkgs.nixlore.dev>
In-Reply-To: <40686.patch.05bc5fed2886@nixpkgs.nixlore.dev>
References: <40686@nixpkgs.nixlore.dev> <40686.patch.05bc5fed2886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40686#discussion_r189232450
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -62,13 +62,37 @@ in
>          '';
>        };
>  
> +      pubkeyAcceptedKeyTypes  = mkOption {
> +        type = types.str;
> +        default = "+ssh-dss";

I'd put the comment above this line.
