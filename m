From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] weechat: allow specifying dicts for spellchecking
Date: Tue, 03 Apr 2018 14:58:21 +0000
Message-ID: <38393.rc178854513@nixpkgs.nixlore.dev>
In-Reply-To: <38393.rc178829105@nixpkgs.nixlore.dev>
References: <38393@nixpkgs.nixlore.dev> <38393.rc178829105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38393#discussion_r178854513
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
> @@ -26,6 +34,16 @@ let
>    ];
>    enabledPlugins = builtins.filter (p: p.enabled) plugins;
>  
> +  aspellDictEnv = buildEnv{

Good idea, I don't think the same can be done for the enchant/hunspell pair without a bit more plumbing though.
