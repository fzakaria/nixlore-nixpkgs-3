From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gollum: enable emoji and file uploads
Date: Wed, 06 Dec 2017 09:00:52 +0000
Message-ID: <32373.rc155177067@nixpkgs.nixlore.dev>
In-Reply-To: <32373.patch.33003ce37e78@nixpkgs.nixlore.dev>
References: <32373@nixpkgs.nixlore.dev> <32373.patch.33003ce37e78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32373#discussion_r155177067
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gollum.nix b/nixos/modules/services/misc/gollum.nix
> @@ -91,6 +103,8 @@ in
>              --config ${builtins.toFile "gollum-config.rb" cfg.extraConfig} \
>              --ref ${cfg.branch} \
>              ${optionalString cfg.mathjax "--mathjax"} \
> +            ${optionalString cfg.emoji "--emoji"} \
> +            ${optionalString cfg.allowUploads "--allow-uploads ${cfg.allowUploads}"} \

should be:

```diff
-  ${optionalString cfg.allowUploads "--allow-uploads ${cfg.allowUploads}"} \
+ ${optionalString (cfg.allowUploads != null) "--allow-uploads ${cfg.allowUploads}"} \
```

null does not evaluate to bool.
