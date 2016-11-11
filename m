From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildbot: 0.9.0rc4 -> 0.9.0.post1
Date: Fri, 11 Nov 2016 17:12:41 +0000
Message-ID: <19759.rc87623214@nixpkgs.nixlore.dev>
In-Reply-To: <19759@nixpkgs.nixlore.dev>
References: <19759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19759#discussion_r87623214
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildbot-master/default.nix b/nixos/modules/services/continuous-integration/buildbot-master/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +      description = "Buildbot Continuous Integration Server";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      environment =
> +        let
> +          selectedSessionVars =
> +            lib.filterAttrs (n: v: builtins.elem n [ "NIX_PATH" ])

`lib` should re-export user-facing `builtins`, so `lib.elem` would probably be nicer here.
