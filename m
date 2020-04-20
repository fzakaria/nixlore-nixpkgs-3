From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Mon, 20 Apr 2020 10:32:05 +0000
Message-ID: <82920.rc411270359@nixpkgs.nixlore.dev>
In-Reply-To: <82920.rc411202333@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.rc411202333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r411270359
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

I'm afraid I don't understand the proposed solution.

Do you mean using `${SOME_VAR}` instead of `__ENV__SOME_VAR__ENV__` to represent variables internally? We'd still have to have a step that removes the quotes, transforming `{ "foo": "${BAR}" }` to `{ "foo": ${BAR} }`, as HOCON doesn't interpolate environment variables inside string literals.

Or do you mean constructing the configuration directly from strings? Then it won't be possible for the user to customize it through `services.jitsi-meet.config`.

Can you elaborate a bit please?
