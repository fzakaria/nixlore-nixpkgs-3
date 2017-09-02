From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat: add FHS wrapper
Date: Sat, 02 Sep 2017 18:04:56 +0000
Message-ID: <28897.rc136700661@nixpkgs.nixlore.dev>
In-Reply-To: <28897.patch.784ccb6244b2@nixpkgs.nixlore.dev>
References: <28897@nixpkgs.nixlore.dev> <28897.patch.784ccb6244b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28897#discussion_r136700661
X-GitHub-Login: Mic92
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

I have not yet understood, how `buildFHSUserEnv` is useful here.
