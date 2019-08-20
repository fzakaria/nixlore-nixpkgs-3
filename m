From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Google clasp
Date: Tue, 20 Aug 2019 08:15:57 +0000
Message-ID: <43376.rc315560358@nixpkgs.nixlore.dev>
In-Reply-To: <43376.rc314977053@nixpkgs.nixlore.dev>
References: <43376@nixpkgs.nixlore.dev> <43376.rc314977053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43376#discussion_r315560358
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/google-clasp/default.nix b/pkgs/development/misc/google-clasp/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +in
> +(import ./google-clasp.nix {
> +  inherit pkgs;
> +  inherit (stdenv.hostPlatform) system;
> +})."@google/clasp-${version}".override rec {
> +  preRebuild = ''
> +    patch -p1 <<<"${builtins.readFile ./dotf.patch}"
> +  '';

Seems fine for now. However I'd like to refresh my knowledge about the node2nix codebase first to check if there's a proper workaround (otherwise I'd file an issue there later).
