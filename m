From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Weechat plugin split
Date: Wed, 07 Jun 2017 11:36:05 +0000
Message-ID: <25274.rc120601016@nixpkgs.nixlore.dev>
In-Reply-To: <25274.rc119174526@nixpkgs.nixlore.dev>
References: <25274@nixpkgs.nixlore.dev> <25274.rc119174526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25274#discussion_r120601016
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
> @@ -1,81 +1,129 @@
> [...]
> -}
> +    pluginsDir = runCommand "weechat-plugins" {} ''
> +      mkdir -p $out/plugins
> +      for plugin in ${lib.concatMapStringsSep " " (p: p.pluginFile) plugins} ; do
> +        ln -s $plugin $out/plugins
> +      done
> +    '';
> +  in writeScriptBin "weechat" ''

Not sure how that would work in this case, since the paths are the actual shared libraries and not the derivations.
