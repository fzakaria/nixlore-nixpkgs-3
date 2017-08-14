From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Overlays: allow overlays to be specified as a file
Date: Mon, 14 Aug 2017 20:22:13 +0000
Message-ID: <28228.rc133051269@nixpkgs.nixlore.dev>
In-Reply-To: <28228.patch.3c5f948611e0@nixpkgs.nixlore.dev>
References: <28228@nixpkgs.nixlore.dev> <28228.patch.3c5f948611e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28228#discussion_r133051269
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/impure.nix b/pkgs/top-level/impure.nix
> @@ -40,18 +40,34 @@ in
> [...]
> +          import path;
>      in
> -      if dirPath != "" then
> -        overlays dirPath
> -      else if dirCheck dirHome then overlays dirHome
> +      if pathOverlays != "" && pathExists pathOverlays then overlays pathOverlays
> +      else if pathExists homeOverlaysFile && pathExists homeOverlaysDir then
> +        throw ("Precisely one of " + homeOverlaysFile + " and " + homeOverlaysDir + " must exist")

nit: This message is not clear, and it should at least suggest one solution to solve the problem.

```nix
  throw ''
    Nixpkgs cannot handle overlays when both ${homeOverlaysFile} and ${homeOverlaysDir} exist.
    Try to remove one of them and try again.
  ''
```
