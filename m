From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gaia: init at 2.4.5
Date: Mon, 07 Oct 2019 04:11:22 +0000
Message-ID: <70372.rc331840289@nixpkgs.nixlore.dev>
In-Reply-To: <70372.rc331698076@nixpkgs.nixlore.dev>
References: <70372@nixpkgs.nixlore.dev> <70372.rc331698076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70372#discussion_r331840289
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gaia/default.nix b/pkgs/development/libraries/gaia/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  ]
> +    ++ lib.optionals (pythonSupport) [
> +      pythonEnv
> +    ]
> +  ;
> +  wafConfigureFlags = [
> +  ]
> +    ++ lib.optionals (pythonSupport) [ "--with-python-bindings" ]

Again, similar to the superfluous empty lists/strings it's just personal opinion, but I do not find `lib.optional` a bad thing, because the less scanning one needs to do for `[` and `]` the better IMO. But again, it's a matter of personal preference, and I also tend to use `lib.singleton` a lot, where other people would probably shriek in horror ;-)
