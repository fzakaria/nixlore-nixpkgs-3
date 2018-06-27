From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Upstream PLIST handling
Date: Wed, 27 Jun 2018 21:50:59 +0000
Message-ID: <42669.rc198652706@nixpkgs.nixlore.dev>
In-Reply-To: <42669.patch.337b58950b9f@nixpkgs.nixlore.dev>
References: <42669@nixpkgs.nixlore.dev> <42669.patch.337b58950b9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42669#discussion_r198652706
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -175,4 +175,52 @@ rec {
> [...]
> +    (pprLiteral ind "<dict>")
> +    (pprAttr ind x)
> +    (pprLiteral ind "</dict>")
> +  ];
> +
> +  attrFilter = name: value: name != "_module" && value != null;
> +
> +  pprAttr = ind: x: libStr.concatStringsSep "\n" (lib.flatten (lib.mapAttrsToList (name: value: lib.optional (attrFilter name value) [

Line length
