From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update rspamd
Date: Thu, 27 Sep 2018 13:16:15 +0000
Message-ID: <40434.rc220918072@nixpkgs.nixlore.dev>
In-Reply-To: <40434.rc199333567@nixpkgs.nixlore.dev>
References: <40434@nixpkgs.nixlore.dev> <40434.rc199333567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40434#discussion_r220918072
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/rspamd.nix b/nixos/modules/services/mail/rspamd.nix
> @@ -323,6 +372,7 @@ in
>          value = {
>            description = "Rspamd socket ${toString each.index} for worker ${each.name}";
>            wantedBy = [ "sockets.target" ];
> +          after = optional (each.name == "rspamd_proxy") "postfix.service";

This should be not required when socket activation is used.
