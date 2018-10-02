From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP nixos/nix-daemon: Organize buildMachine options with a submodule
Date: Tue, 02 Oct 2018 00:28:10 +0000
Message-ID: <47636.rc221796575@nixpkgs.nixlore.dev>
In-Reply-To: <47636.patch.bef47ff9f33c@nixpkgs.nixlore.dev>
References: <47636@nixpkgs.nixlore.dev> <47636.patch.bef47ff9f33c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47636#discussion_r221796575
X-GitHub-Login: grahamc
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

Probably should either drop the `"` or at least move the quote out of the literal element.
