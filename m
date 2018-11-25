From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rspamd: Allow worker type to be proxy again
Date: Sun, 25 Nov 2018 14:29:47 +0000
Message-ID: <51012.rc236075431@nixpkgs.nixlore.dev>
In-Reply-To: <51012.rc236075380@nixpkgs.nixlore.dev>
References: <51012@nixpkgs.nixlore.dev> <51012.rc236075380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51012#discussion_r236075431
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/rspamd.nix b/nixos/modules/services/mail/rspamd.nix
> @@ -144,9 +158,10 @@ let
>        ${concatStringsSep "\n" (mapAttrsToList (name: value: let
>            includeName = if name == "rspamd_proxy" then "proxy" else name;
>            tryOverride = if value.extraConfig == "" then "true" else "false";
> +          type = if value.type == "proxy" then "rspamd_proxy" else value.type;

Ohhh nice, would be a lot easier. Would need a `builtins.trace` in it though and couldn't use the NixOS `warnings` options, but that's fine by me.
