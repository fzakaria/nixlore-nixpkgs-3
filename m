From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos cups: support for socket activation [WIP]
Date: Mon, 14 May 2018 18:55:33 +0000
Message-ID: <40491.rc188061062@nixpkgs.nixlore.dev>
In-Reply-To: <40491.patch.b126c999f16e@nixpkgs.nixlore.dev>
References: <40491@nixpkgs.nixlore.dev> <40491.patch.b126c999f16e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40491#discussion_r188061062
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
> @@ -259,8 +280,31 @@ in
> [...]
>        };
> -    };
>  
> +      startWhenNeeded = mkOption {
> +        type = types.bool;
> +        default = true;
> +        description = ''
> +          Start CUPS processes on demand.

Specifying expected extra latency on a specific piece of hardware would be useful. Something like

`On my Intel-<specific model> this delays a printing dialog by 2.4 seconds`.
