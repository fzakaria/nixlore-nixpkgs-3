From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP nixos/nix-daemon: Organize buildMachine options with a submodule
Date: Wed, 05 Dec 2018 03:24:05 +0000
Message-ID: <47636.rc238920449@nixpkgs.nixlore.dev>
In-Reply-To: <47636.rc221796575@nixpkgs.nixlore.dev>
References: <47636@nixpkgs.nixlore.dev> <47636.rc221796575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47636#discussion_r238920449
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -189,7 +189,92 @@ in
> [...]
> +              '';
> +            };
> +            sshKey = mkOption {
> +              type = types.string;
> +              default = "-";
> +              description = ''
> +                The path to the SSH private key with which to authenticate with
> +                the build machine. <literal>"-"</literal> indicates falling back

I think I mean the quote to be there to show the Nix literal one would write, rather than string literal, leaving it to the literal to figure out that `-` only makes sense as a string.
