From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Mon, 20 Apr 2020 15:52:50 +0000
Message-ID: <82920.rc411491297@nixpkgs.nixlore.dev>
In-Reply-To: <82920.rc411202333@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.rc411202333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r411491297
X-GitHub-Login: flokli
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

Aaah… so the problem here is that `builtins.toJSON` will quote all strings, and HOCON won't replace environment vars if they're inside double quotes?
