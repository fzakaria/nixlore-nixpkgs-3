From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildbot: 0.9.0rc4 -> 0.9.0.post1
Date: Wed, 16 Nov 2016 22:35:21 +0000
Message-ID: <19759.rc88347589@nixpkgs.nixlore.dev>
In-Reply-To: <19759@nixpkgs.nixlore.dev>
References: <19759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19759#discussion_r88347589
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildbot-master/default.nix b/nixos/modules/services/continuous-integration/buildbot-master/default.nix
> @@ -0,0 +1,243 @@
> [...]
> +          selectedSessionVars =
> +            lib.filterAttrs (n: v: lib.elem n [ "NIX_PATH" ])
> +              config.environment.sessionVariables;
> +        in
> +          selectedSessionVars //
> +            { BUILDBOT_HOME = cfg.home;
> +              BUILDBOT_DIR = cfg.buildbotDir;
> +              NIX_REMOTE = "daemon";

Hmm, what's this about?
