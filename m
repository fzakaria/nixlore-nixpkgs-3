From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-daemon: add support for 'idle' IO scheduling class
Date: Sat, 11 Feb 2017 19:43:51 +0000
Message-ID: <22672.rc100675161@nixpkgs.nixlore.dev>
In-Reply-To: <22672.rc100671815@nixpkgs.nixlore.dev>
References: <22672@nixpkgs.nixlore.dev> <22672.rc100671815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22672#discussion_r100675161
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

I hear what you're saying.  The problem is that "idle" supersedes the numeric priority, so then the documentation for the numeric priority setting would have to have a clause like "... unless idle=true, in which case this setting is ignored" ... which I think is *also* confusing.  :-/
