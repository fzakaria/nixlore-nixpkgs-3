From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Mon, 27 Apr 2020 09:42:40 +0000
Message-ID: <82920.rc415666030@nixpkgs.nixlore.dev>
In-Reply-To: <82920.rc411209824@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.rc411209824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r415666030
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

Seems we need to keep that specific environment variable substitution as explained in https://github.com/NixOS/nixpkgs/pull/82920#discussion_r411491297, this might probably still need a comment.
