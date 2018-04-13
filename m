From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prosody: add user/group options, fix pidfile path
Date: Fri, 13 Apr 2018 09:36:43 +0000
Message-ID: <38820.rc181335130@nixpkgs.nixlore.dev>
In-Reply-To: <38820.patch.ec1419bad815@nixpkgs.nixlore.dev>
References: <38820@nixpkgs.nixlore.dev> <38820.patch.ec1419bad815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38820#discussion_r181335130
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -475,15 +487,15 @@ in
>          '') cfg.virtualHosts) }
>      '';
>  
> -    users.extraUsers.prosody = {
> +    users.extraUsers.prosody = mkIf (cfg.user == prosody) {

prosody should be in quotes
