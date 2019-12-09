From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/slim: reintroduce
Date: Mon, 09 Dec 2019 23:16:50 +0000
Message-ID: <75389.rc355738122@nixpkgs.nixlore.dev>
In-Reply-To: <75389.patch.8a54abc4a0e8@nixpkgs.nixlore.dev>
References: <75389@nixpkgs.nixlore.dev> <75389.patch.8a54abc4a0e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75389#discussion_r355738122
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -321,14 +321,15 @@ in
> [...]
>            '';
>            description = "Command to start the display manager.";
>          };
>  
>          environment = mkOption {
>            type = types.attrsOf types.unspecified;
>            default = {};
> +          example = { SLIM_CFGFILE = "/etc/slim.conf"; };

I do not think it is good idea to include it in the example, as it will conflict with the SLiM module when used.
