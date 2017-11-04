From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat: add FHS wrapper
Date: Sat, 04 Nov 2017 05:43:53 +0000
Message-ID: <28897.rc148923735@nixpkgs.nixlore.dev>
In-Reply-To: <28897.rc136700661@nixpkgs.nixlore.dev>
References: <28897@nixpkgs.nixlore.dev> <28897.rc136700661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28897#discussion_r148923735
X-GitHub-Login: jluttine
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

I'm not entirely sure about this, but would the following pull request offer a better(?) solution to the problem this FHS approach is solving: https://github.com/NixOS/nixpkgs/pull/25274 Or are they solving different problems?
