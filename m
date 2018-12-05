From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat: seperate weechat-unwrapped from wrapper
Date: Wed, 05 Dec 2018 15:23:19 +0000
Message-ID: <44102.rc239109370@nixpkgs.nixlore.dev>
In-Reply-To: <44102.rc239097413@nixpkgs.nixlore.dev>
References: <44102@nixpkgs.nixlore.dev> <44102.rc239097413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44102#discussion_r239109370
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/wrapper.nix b/pkgs/applications/networking/irc/weechat/wrapper.nix
> @@ -0,0 +1,57 @@
> [...]
> +      done
> +    '';
> +
> +  in (writeScriptBin "weechat" ''
> +    #!${stdenv.shell}
> +    export WEECHAT_EXTRA_LIBDIR=${pluginsDir}
> +    ${lib.concatMapStringsSep "\n" (p: lib.optionalString (p ? extraEnv) p.extraEnv) plugins}
> +    exec ${weechat}/bin/weechat "$@"

https://github.com/NixOS/nixpkgs/pull/51571
