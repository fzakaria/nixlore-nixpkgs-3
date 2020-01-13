From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quartus: init at 19.1.0.670
Date: Mon, 13 Jan 2020 13:20:08 +0000
Message-ID: <75561.rc365798882@nixpkgs.nixlore.dev>
In-Reply-To: <75561.rc365299431@nixpkgs.nixlore.dev>
References: <75561@nixpkgs.nixlore.dev> <75561.rc365299431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75561#discussion_r365798882
X-GitHub-Login: kwohlfahrt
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

I've removed the custom message. The default message now suggests `nix-store --add-fixed sha256` or `nix-prefetch-url --type sha256 file://path/to`.
