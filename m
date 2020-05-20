From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Overlays: allow overlays to be specified as a file
Date: Wed, 20 May 2020 18:36:42 +0000
Message-ID: <28228.rc428227289@nixpkgs.nixlore.dev>
In-Reply-To: <28228.patch.3c5f948611e0@nixpkgs.nixlore.dev>
References: <28228@nixpkgs.nixlore.dev> <28228.patch.3c5f948611e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28228#discussion_r428227289
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/impure.nix b/pkgs/top-level/impure.nix
> @@ -40,18 +40,36 @@ in
> [...]
>      in
> -      if dirPath != "" then
> -        overlays dirPath
> -      else if dirCheck dirHome then overlays dirHome
> +      if pathOverlays != "" && pathExists pathOverlays then overlays pathOverlays
> +      else if pathExists homeOverlaysFile && pathExists homeOverlaysDir then
> +        throw ''
> +          Nixpkgs overlays can be specified with ${homeOverlaysFile} or ${homeOverlaysDir}, but not both.

Yeah, this is not very helpful message. I am trying to get rust nightly and got this message. Now finding with google lead me here. I still do not know what I should do.
