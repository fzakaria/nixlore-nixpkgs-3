From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs module: Clean up platform options
Date: Fri, 06 Apr 2018 00:28:35 +0000
Message-ID: <38485.rc179635115@nixpkgs.nixlore.dev>
In-Reply-To: <38485.patch.c6f7d4367894@nixpkgs.nixlore.dev>
References: <38485@nixpkgs.nixlore.dev> <38485.patch.c6f7d4367894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38485#discussion_r179635115
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/eval-config.nix b/nixos/lib/eval-config.nix
> @@ -36,7 +36,7 @@ let
>      _file = ./eval-config.nix;
>      key = _file;
>      config = {
> -      nixpkgs.system = lib.mkDefault system_;
> +      nixpkgs.localSystem = lib.mkDefault { inherit system; };

The ` ? builtins.currentSystem` fallback above is no longer needed. At some future point I'll make this work with an `// optionalAttrs (args ? system) { .. }` instead.
