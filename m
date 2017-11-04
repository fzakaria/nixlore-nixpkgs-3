From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat: add FHS wrapper
Date: Sat, 04 Nov 2017 08:39:57 +0000
Message-ID: <28897.rc148925762@nixpkgs.nixlore.dev>
In-Reply-To: <28897.rc136700661@nixpkgs.nixlore.dev>
References: <28897@nixpkgs.nixlore.dev> <28897.rc136700661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28897#discussion_r148925762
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

no, this was just an experiment to get Weechat running with nix-based plugins and to get some feedback (and maybe integrate this into nixpkgs).
I didn't see the efforts in #25274, however this seems to be quite interesting and I'd close this as soon as this is merged.
