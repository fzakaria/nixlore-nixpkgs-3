From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP nixos/nix-daemon: Organize buildMachine options with a submodule
Date: Tue, 02 Oct 2018 00:34:21 +0000
Message-ID: <47636.rc221797453@nixpkgs.nixlore.dev>
In-Reply-To: <47636.rc221796821@nixpkgs.nixlore.dev>
References: <47636@nixpkgs.nixlore.dev> <47636.rc221796821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47636#discussion_r221797453
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -189,7 +189,92 @@ in
> [...]
> +            };
> +            supportedFeatures = mkOptions {
> +              type = types.listOf types.string;
> +              default = [];
> +              decriptions = ''
> +                A list of features derivations built with this remote may choose
> +                to use or not. (See the documentation on Nix itself for what
> +                those features are.)

I was hoping somewhere else might actually list valid features, but https://nixos.org/nix/manual/#chap-distributed-builds again just says they exist, other than the "kvm" example.
