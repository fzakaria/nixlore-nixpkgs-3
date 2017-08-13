From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Overlays: allow overlays to be specified as a file
Date: Sun, 13 Aug 2017 13:31:29 +0000
Message-ID: <28228.rc132842366@nixpkgs.nixlore.dev>
In-Reply-To: <28228.patch.3c5f948611e0@nixpkgs.nixlore.dev>
References: <28228@nixpkgs.nixlore.dev> <28228.patch.3c5f948611e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28228#discussion_r132842366
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/impure.nix b/pkgs/top-level/impure.nix
> @@ -40,18 +40,25 @@ in
> [...]
>      in
> -      if dirPath != "" then
> -        overlays dirPath
> -      else if dirCheck dirHome then overlays dirHome
> +      if pathOverlays != "" then
> +        overlays pathOverlays
> +      else if pathExists homeOverlaysFile then overlays homeOverlaysFile
> +      else if pathExists homeOverlaysDir then overlays homeOverlaysFile

What if there is a file named `overlay` without extensions?
