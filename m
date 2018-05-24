From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add versions to packages missing it
Date: Thu, 24 May 2018 07:49:04 +0000
Message-ID: <41009.rc190493004@nixpkgs.nixlore.dev>
In-Reply-To: <41009.r122873265@nixpkgs.nixlore.dev>
References: <41009@nixpkgs.nixlore.dev> <41009.r122873265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41009#discussion_r190493004
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
> @@ -117,7 +117,7 @@ in if configure == null then weechat else
>          ln -s $plugin $out/plugins
>        done
>      '';
> -  in (writeScriptBin "weechat" ''
> +  in (writeScriptBin "weechat-${stdenv.lib.getVersion weechat}" ''

This would change script's name.
