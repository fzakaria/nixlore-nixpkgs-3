From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prosody: add user/group options, fix pidfile path
Date: Thu, 12 Apr 2018 17:09:32 +0000
Message-ID: <38820.rc181155420@nixpkgs.nixlore.dev>
In-Reply-To: <38820.patch.ec1419bad815@nixpkgs.nixlore.dev>
References: <38820@nixpkgs.nixlore.dev> <38820.patch.ec1419bad815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38820#discussion_r181155420
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -475,15 +487,15 @@ in
> [...]
>  
> -    users.extraUsers.prosody = {
> +    users.extraUsers."${cfg.user}" = {
>        uid = config.ids.uids.prosody;
>        description = "Prosody user";
>        createHome = true;
> -      group = "prosody";
> +      group = "${cfg.group}";

`inherit (cfg) group`
