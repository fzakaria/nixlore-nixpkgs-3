From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Google clasp
Date: Sun, 18 Aug 2019 09:43:27 +0000
Message-ID: <43376.rc314977053@nixpkgs.nixlore.dev>
In-Reply-To: <43376.patch.69917c6c997f@nixpkgs.nixlore.dev>
References: <43376@nixpkgs.nixlore.dev> <43376.patch.69917c6c997f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43376#discussion_r314977053
X-GitHub-Login: turboMaCk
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

I'm not sure but there might be hook `patches` to which you can just simply list files. But I don't think I ever used it in case of node2nix.
