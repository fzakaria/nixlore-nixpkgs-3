From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat: add FHS wrapper
Date: Sun, 03 Sep 2017 09:59:51 +0000
Message-ID: <28897.rc136713013@nixpkgs.nixlore.dev>
In-Reply-To: <28897.rc136700661@nixpkgs.nixlore.dev>
References: <28897@nixpkgs.nixlore.dev> <28897.rc136700661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28897#discussion_r136713013
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/wrapper.nix b/pkgs/applications/networking/irc/weechat/wrapper.nix
> @@ -0,0 +1,29 @@
> [...]
> +    '';
> +
> +    pluginScripts = map (a: ''
> +      mkdir -p ${homeDir}/$(dirname ${a})
> +      cp -f ${plugins."${a}"}/share/$(basename ${a}) ${homeDir}/${a}
> +    '') (builtins.attrNames plugins);
> +  in
> +    buildFHSUserEnv {

The idea was inspired by the following article: http://sandervanderburg.blogspot.de/2013/09/composing-fhs-compatible-chroot.html

WeeChat modifies its HOME directory during runtime, so the HOME directory must live in an imperative/writable environment.

In the previous PR of mine I packaged a script for WeeChat and @fpletz asked for an approach to load this into WeeChat. Now I'm trying to build an environment here which can be used by Nix to load such packaged scripts into it, but is writable as well due to the runtime behavior of WeeChat.

If you know a better approach, I'm happy to discuss about it :-)
