From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Mon, 20 Apr 2020 08:57:25 +0000
Message-ID: <82920.rc411209824@nixpkgs.nixlore.dev>
In-Reply-To: <82920.patch.8e8a3d7e12fa@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.patch.8e8a3d7e12fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r411209824
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
> @@ -0,0 +1,503 @@
> [...]
> +      assertion = let
> +        p = x: if isString x then (hasPrefix "__ENV__" x) == (hasSuffix "__ENV__" x)
> +          else if isList x then builtins.all p x
> +          else if isAttrs x then p (builtins.attrValues x)
> +          else true;
> +      in p jvbConfig;
> +    }];
> +  };

As expessed above, if we'd use HOCON's environment variable syntax from the start, we wouldn't need to add our own assertions here.
