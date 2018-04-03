From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] weechat: allow specifying dicts for spellchecking
Date: Tue, 03 Apr 2018 14:23:21 +0000
Message-ID: <38393.rc178841496@nixpkgs.nixlore.dev>
In-Reply-To: <38393.rc178829105@nixpkgs.nixlore.dev>
References: <38393@nixpkgs.nixlore.dev> <38393.rc178829105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38393#discussion_r178841496
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
> @@ -26,6 +34,16 @@ let
>    ];
>    enabledPlugins = builtins.filter (p: p.enabled) plugins;
>  
> +  aspellDictEnv = buildEnv{

I think it is better to let one override the `aspell` derivation and pass in one that has required dicts (e.g. using `aspellWithDicts` than having the dicts as an option. This way it is guaranteed the dicts match with the aspell build.
