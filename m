From: "griff" <griff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update rspamd
Date: Sat, 30 Jun 2018 22:10:08 +0000
Message-ID: <40434.rc199333567@nixpkgs.nixlore.dev>
In-Reply-To: <40434.patch.87957763d11a@nixpkgs.nixlore.dev>
References: <40434@nixpkgs.nixlore.dev> <40434.patch.87957763d11a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40434#discussion_r199333567
X-GitHub-Login: griff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/rspamd.nix b/nixos/modules/services/mail/rspamd.nix
> @@ -323,6 +372,7 @@ in
>          value = {
>            description = "Rspamd socket ${toString each.index} for worker ${each.name}";
>            wantedBy = [ "sockets.target" ];
> +          after = optional (each.name == "rspamd_proxy") "postfix.service";

Shouldn't this be before? You want the socket to be started before postfix uses it.
