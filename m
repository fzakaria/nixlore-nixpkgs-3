From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-daemon: add support for 'idle' IO scheduling class
Date: Sun, 12 Feb 2017 15:38:44 +0000
Message-ID: <22672.rc100695689@nixpkgs.nixlore.dev>
In-Reply-To: <22672.rc100671815@nixpkgs.nixlore.dev>
References: <22672@nixpkgs.nixlore.dev> <22672.rc100671815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22672#discussion_r100695689
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -151,11 +151,13 @@ in
>        };
>  
>        daemonIONiceLevel = mkOption {
> -        type = types.int;
> +        type = types.either types.int (types.enum ["idle"]);

I like that idea, except that it's not backwards-compatible.  How would we deal with that issue?
