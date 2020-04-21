From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Tue, 21 Apr 2020 22:11:36 +0000
Message-ID: <82920.rc412527014@nixpkgs.nixlore.dev>
In-Reply-To: <82920.rc411202333@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.rc411202333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r412527014
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
> @@ -0,0 +1,503 @@
> [...]
> +    };
> +    bosh = "//${cfg.hostName}/http-bind";
> +  };
> +
> +  # HOCON is a JSON superset that videobridge2 uses for configuration.
> +  # It can substitute environment variables which we use for passwords here.
> +  # https://github.com/lightbend/config/blob/master/README.md
> +  toHOCON = v: builtins.replaceStrings [ ''"__ENV__'' ''__ENV__"'' ] [ "\${" "}" ] (builtins.toJSON v);

Exactly - it's almost unbelievable if you've been staring at nix expressions long enough:grinning:

I guess the proper solution would be to design an encoding of HOCON to nested attrsets and providing functions to construct such expression and serialize it. Not sure whether that's worth the effort if no other module uses it.

Perhaps less hacky solution without the need for assert would be to represent the environment variable by attrset such as `{ __hocon_envvar = "SOMEVARNAME"; }` and implement `toHOCON` by if-elseif-elseif... chain like `lib.generators.toPretty`?
