From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quartus: init at 19.1.0.670
Date: Fri, 10 Jan 2020 15:49:12 +0000
Message-ID: <75561.rc365299431@nixpkgs.nixlore.dev>
In-Reply-To: <75561.patch.38e6c845dcaf@nixpkgs.nixlore.dev>
References: <75561@nixpkgs.nixlore.dev> <75561.patch.38e6c845dcaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75561#discussion_r365299431
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/quartus-prime/default.nix b/pkgs/applications/editors/quartus-prime/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +      require = {name, sha256}: requireFile {
> +        inherit name sha256;
> +
> +        message = ''
> +          This nix expression requires that ${name} is already part of the store.
> +          Download it from ${meta.homepage} and add it to the nix store with:
> +
> +              nix-prefetch-url <URL>

BTW I'd suggest adding here that it can also be done via `nix-store --add <file>`
