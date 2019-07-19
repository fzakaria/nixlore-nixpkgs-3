From: "gazally" <gazally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/cups fixes
Date: Fri, 19 Jul 2019 15:53:28 +0000
Message-ID: <65040.rc305419547@nixpkgs.nixlore.dev>
In-Reply-To: <65040.rc305140530@nixpkgs.nixlore.dev>
References: <65040@nixpkgs.nixlore.dev> <65040.rc305140530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65040#discussion_r305419547
X-GitHub-Login: gazally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
> @@ -172,7 +172,7 @@ in
>  
>        webInterface = mkOption {
>          type = types.bool;
> -        default = true;
> +        default = false;

See: [Always Secure Your localhost Servers](https://davywybiral.blogspot.com/2019/05/always-secure-your-localhost-servers.html)

At a minimum, whether or not you are running the cupsd web interface is available knowledge to any website you visit (or any ad shown on that website).  Since cupsd runs as root and isn't sandboxed and doesn't drop privileges, that web interface would be very interesting to any local attacker who wants to gain root.

Personally I leave it off unless I actually need to use it.
