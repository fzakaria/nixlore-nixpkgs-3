From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] weechat: allow specifying dicts for spellchecking
Date: Tue, 03 Apr 2018 15:40:06 +0000
Message-ID: <38393.rc178869354@nixpkgs.nixlore.dev>
In-Reply-To: <38393.rc178829105@nixpkgs.nixlore.dev>
References: <38393@nixpkgs.nixlore.dev> <38393.rc178829105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38393#discussion_r178869354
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

That didn't seem to be working in my case, which motivated this PR. I think there's value in having this all self contained though, indeed I'm currently running weechat on a server with a user without XDG_DATA_DIRS.

I do agree that patching each user of `enchant` isn't a perfect solution though. Installing them globally doesn't quite fit the nix philosophy though. A much better change would be to patch aspell so that not only the binary can find the dictionaries in `aspellWithDicts` but the library can too (and similarly for hunspell).
