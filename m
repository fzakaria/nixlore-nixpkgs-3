From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitolite: customize .gitolite.rc declaratively
Date: Wed, 13 Sep 2017 17:06:58 +0000
Message-ID: <29295.rc138680861@nixpkgs.nixlore.dev>
In-Reply-To: <29295.rc138679685@nixpkgs.nixlore.dev>
References: <29295@nixpkgs.nixlore.dev> <29295.rc138679685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29295#discussion_r138680861
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitolite.nix b/nixos/modules/services/misc/gitolite.nix
> @@ -7,6 +7,19 @@ let
>    # Use writeTextDir to not leak Nix store hash into file name
>    pubkeyFile = (pkgs.writeTextDir "gitolite-admin.pub" cfg.adminPubkey) + "/gitolite-admin.pub";
>    hooks = lib.concatMapStrings (hook: "${hook} ") cfg.commonHooks;
> +  orNull = cond: val: if cond then val else null;
> +  rcAppendFile =
> +    orNull (cfg.extraGitoliteRc != "") (pkgs.writeText "gitolite-rc-append" rcAppendText);

Well, it would make the line too long, or require splitting the if-then-else construct. I'll see if it can be rewritten elegantly.
