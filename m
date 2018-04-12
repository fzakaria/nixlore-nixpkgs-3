From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prosody: add user/group options, fix pidfile path
Date: Thu, 12 Apr 2018 17:10:48 +0000
Message-ID: <38820.rc181155794@nixpkgs.nixlore.dev>
In-Reply-To: <38820.patch.ec1419bad815@nixpkgs.nixlore.dev>
References: <38820@nixpkgs.nixlore.dev> <38820.patch.ec1419bad815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38820#discussion_r181155794
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -494,9 +506,11 @@ in
>        wantedBy = [ "multi-user.target" ];
>        restartTriggers = [ config.environment.etc."prosody/prosody.cfg.lua".source ];
>        serviceConfig = {
> -        User = "prosody";
> +        User = "${cfg.user}";
> +        Group = "${cfg.user}";

```
User = cfg.user;
Group = cfg.group;
```
