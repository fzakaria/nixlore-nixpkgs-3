From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/home-assistant: allow specifying multiple entrypoints in custom-lovelace-modules; home-assistant-custom-lovelace-modules.flightradar24: set all 3 entrypoints
Date: Tue, 22 Dec 2026 03:37:14 +0000
Message-ID: <604952.rc5011337659@nixpkgs.nixlore.dev>
In-Reply-To: <604952.rc4995369310@nixpkgs.nixlore.dev>
References: <604952@nixpkgs.nixlore.dev> <604952.rc4995369310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604952#discussion_r5011337659
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222033714.3RtzhtKDExNz7ILUpsvNT33p2lVy-caDt3kNR5y180Q@z>

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/README.md b/pkgs/servers/home-assistant/custom-lovelace-modules/README.md
> @@ -2,12 +2,23 @@
> [...]
> +```nix
> +{
> +  passthru.entrypoints = [
> +    "demo-card.js"
> +    "demo-editor-card.js"
> +  ];
> +}
> +```

It seems easy to support both an `entrypoint` string and a list of `entrypoints`, so why not keep support for both and avoid having to refactor the existing lovelace modules?
