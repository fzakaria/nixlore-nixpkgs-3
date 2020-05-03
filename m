From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prosody: add MUC extraConfig + fixes
Date: Sun, 03 May 2020 22:21:11 +0000
Message-ID: <86649.rc419168386@nixpkgs.nixlore.dev>
In-Reply-To: <86649.rc419167126@nixpkgs.nixlore.dev>
References: <86649@nixpkgs.nixlore.dev> <86649.rc419167126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86649#discussion_r419168386
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -792,6 +797,8 @@ in
>  
>        https_ports = ${toLua cfg.httpsPorts}
>  
> +      ${ cfg.extraConfig }

From [the manual](https://prosody.im/doc/configure#overview):
> The configuration is divided into two parts. The first part is known as the "global" section. All settings here apply to the whole server, and are the default for all virtual hosts.
> The second half of the file is a series of VirtualHost and Component definitions. Settings under each VirtualHost or Component line apply only to that host.

When `cfg.extraConfig` is rendered after the muc definition then it only applies to that muc and not globally, which is not how it behaved before and probably not what you want.
