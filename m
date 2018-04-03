From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] weechat: allow specifying dicts for spellchecking
Date: Tue, 03 Apr 2018 15:32:02 +0000
Message-ID: <38393.rc178866536@nixpkgs.nixlore.dev>
In-Reply-To: <38393.rc178829105@nixpkgs.nixlore.dev>
References: <38393@nixpkgs.nixlore.dev> <38393.rc178829105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38393#discussion_r178866536
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
> @@ -26,6 +34,16 @@ let
>    ];
>    enabledPlugins = builtins.filter (p: p.enabled) plugins;
>  
> +  aspellDictEnv = buildEnv{

Enchant [will pick up](https://github.com/AbiWord/enchant/blob/8ea3877062d7779a685fd326793d84dc6f8122cd/providers/enchant_hunspell.cpp#L188) hunspell dictionaries from `XDG_DATA_DIRS`. Why not just install them globally with an enchant module, instead of overriding each package separately?
