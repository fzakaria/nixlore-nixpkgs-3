From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fish: generate autocompletions from man pages
Date: Tue, 18 Dec 2018 09:23:28 +0000
Message-ID: <52464.rc242459116@nixpkgs.nixlore.dev>
In-Reply-To: <52464.patch.5cc63776472e@nixpkgs.nixlore.dev>
References: <52464@nixpkgs.nixlore.dev> <52464.patch.5cc63776472e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52464#discussion_r242459116
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -169,6 +169,46 @@ in
> [...]
> +
> +    environment.etc."fish/generated_completions".source =
> +      let
> +        generateCompletions = package: pkgs.runCommand
> +          "${package.name}-fish-completions"
> +          {
> +            src = package;
> +            buildInputs = [ pkgs.python3 pkgs.fish ];

python3 belongs to `nativeBuildInputs` here.
