From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass-ui: init at 0.7.0
Date: Sun, 28 Jun 2020 10:51:18 +0000
Message-ID: <86169.rc446634760@nixpkgs.nixlore.dev>
In-Reply-To: <86169.patch.5e1cf2dbc31a@nixpkgs.nixlore.dev>
References: <86169@nixpkgs.nixlore.dev> <86169.patch.5e1cf2dbc31a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86169#discussion_r446634760
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gopass-ui/node-dependencies.nix b/pkgs/applications/misc/gopass-ui/node-dependencies.nix
> @@ -0,0 +1,184 @@
> [...]
> +    name = "path.txt";
> +    text = content;
> +  });
> +
> +  buildInputs = [
> +    # Patching various `package.json` files.
> +    jq
> +  ] ++ stdenv.lib.optionals stdenv.isDarwin [ xcbuild darwin.DarwinTools ];

I've managed to build on darwin with this fix:
```suggestion
  ] ++ stdenv.lib.optionals stdenv.isDarwin [ xcbuild darwin.DarwinTools darwin.apple_sdk.frameworks.CoreServices ];
```
