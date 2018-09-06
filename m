From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/weechat: add module
Date: Thu, 06 Sep 2018 14:07:40 +0000
Message-ID: <45728.rc215639107@nixpkgs.nixlore.dev>
In-Reply-To: <45728.patch.a8efe614123e@nixpkgs.nixlore.dev>
References: <45728@nixpkgs.nixlore.dev> <45728.patch.a8efe614123e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45728#discussion_r215639107
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
> @@ -78,52 +79,77 @@ let
> [...]
> +        ((index+=1))
> +        if [[ "$i" = "--run-command" || "$i" = "-r" ]]; then
> +          next="$next;''${list[$index]}"
> +        fi
> +      done
> +      export WEECHAT_EXTRA_LIBDIR=${pluginsDir}
> +      ${lib.concatMapStringsSep "\n" (p: lib.optionalString (p ? extraEnv) p.extraEnv) plugins}
> +      exec ${weechat}/bin/${bin} "$@" --run-command "$next;${init}"

This would double the `--run-commands` if https://github.com/weechat/weechat/issues/1248#issuecomment-419056035 is implemented right? If so, you should add a comment to the `version` attribute reminding whoever updates weechat to adjust that.
