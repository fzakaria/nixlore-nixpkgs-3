From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Overlays: allow overlays to be specified as a file
Date: Sun, 13 Aug 2017 13:23:12 +0000
Message-ID: <28228.rc132842189@nixpkgs.nixlore.dev>
In-Reply-To: <28228.patch.3c5f948611e0@nixpkgs.nixlore.dev>
References: <28228@nixpkgs.nixlore.dev> <28228.patch.3c5f948611e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28228#discussion_r132842189
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/impure.nix b/pkgs/top-level/impure.nix
> @@ -40,18 +40,25 @@ in
> [...]
> -            (attrNames content));
> +      pathOverlays = try (if pathExists <nixpkgs-overlays> then <nixpkgs-overlays> else "") "";
> +      homeOverlaysDir = homeDir + "/.config/nixpkgs/overlays";
> +      homeOverlaysFile = homeDir + "/.config/nixpkgs/overlays.nix";
> +      overlays = path:
> +        # check if the path is a directory or a file
> +        if pathExists (path + "/.")
> +        # it's a directory, so the set of overlays from the directory, ordered lexicographically

nit: move this comment under the then branch.
