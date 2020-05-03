From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prosody: add MUC extraConfig + fixes
Date: Sun, 03 May 2020 22:11:31 +0000
Message-ID: <86649.rc419167623@nixpkgs.nixlore.dev>
In-Reply-To: <86649.rc419167126@nixpkgs.nixlore.dev>
References: <86649@nixpkgs.nixlore.dev> <86649.rc419167126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86649#discussion_r419167623
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -792,6 +797,8 @@ in
>  
>        https_ports = ${toLua cfg.httpsPorts}
>  
> +      ${ cfg.extraConfig }

Not OP, but this makes impossible for the generic `extraConfig` to be interpreted as part of the MUC component config. It does make sense.
