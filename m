From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ejabberd: refactor module, add test
Date: Wed, 17 Apr 2019 05:26:17 +0000
Message-ID: <59731.rc276083470@nixpkgs.nixlore.dev>
In-Reply-To: <59731.patch.2b84c8d5604c@nixpkgs.nixlore.dev>
References: <59731@nixpkgs.nixlore.dev> <59731.patch.2b84c8d5604c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59731#discussion_r276083470
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ejabberd.nix b/nixos/tests/ejabberd.nix
> @@ -0,0 +1,303 @@
> [...]
> +
> +              if xmpp.connect(('${nodes.server.config.networking.primaryIPAddress}', 5222)):
> +                  xmpp.process(block=True)
> +              else:
> +                  print("Unable to connect.")
> +                  sys.exit(1)
> +        '';
> +      in [ (pkgs.python3.withPackages (ps: [ ps.sleekxmpp ])) sendMessage ];

```suggestion
      in [ sendMessage ];
```
