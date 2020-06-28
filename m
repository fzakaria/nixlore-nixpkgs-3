From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass-ui: init at 0.7.0
Date: Sun, 28 Jun 2020 20:29:37 +0000
Message-ID: <86169.rc446694605@nixpkgs.nixlore.dev>
In-Reply-To: <86169.rc446634760@nixpkgs.nixlore.dev>
References: <86169@nixpkgs.nixlore.dev> <86169.rc446634760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86169#discussion_r446694605
X-GitHub-Login: jraygauthier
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

Alright, added this.
