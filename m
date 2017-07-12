From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Weechat plugin split
Date: Wed, 12 Jul 2017 05:20:21 +0000
Message-ID: <25274.rc126866145@nixpkgs.nixlore.dev>
In-Reply-To: <25274.rc119173077@nixpkgs.nixlore.dev>
References: <25274@nixpkgs.nixlore.dev> <25274.rc119173077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25274#discussion_r126866145
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
> @@ -1,81 +1,129 @@
> [...]
> +      availablePlugins = let
> +          simplePlugin = name: {pluginFile = "${weechat.${name}}/lib/weechat/plugins/${name}.so";};
> +        in rec {
> +          python = {
> +            pluginFile = "${weechat.python}/lib/weechat/plugins/python.so";
> +            withPackages = pkgsFun: (python // {
> +              extraEnv = ''
> +                export PYTHONHOME="${pythonPackages.python.withPackages pkgsFun}"

What python.withPackages does is build an environment containing symlinks to all the packages *and* a python wrapper which sets `PYTHONHOME` to the location of the resulting environment. The wrapper won't actually be used by weechat's python plugin, but the python plugin does load the python interpreter as a shared library and at that point the interpreter looks at PYTHONHOME to see where to import stuff from.
