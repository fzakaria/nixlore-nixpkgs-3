From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/cups fixes
Date: Fri, 19 Jul 2019 16:55:08 +0000
Message-ID: <65040.rc305441424@nixpkgs.nixlore.dev>
In-Reply-To: <65040.rc305140530@nixpkgs.nixlore.dev>
References: <65040@nixpkgs.nixlore.dev> <65040.rc305140530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65040#discussion_r305441424
X-GitHub-Login: matthewbauer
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

Yeah, perhaps we can leave it as is. I didn't realize that other distros did the same thing. My opinion is that it's usually best to enable as little as possible and the web interface is definitely not needed for normal cups usage
