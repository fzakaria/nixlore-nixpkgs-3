From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Platform normalization
Date: Tue, 11 Apr 2017 19:02:39 +0000
Message-ID: <24610.rc110987301@nixpkgs.nixlore.dev>
In-Reply-To: <24610.rc110948738@nixpkgs.nixlore.dev>
References: <24610@nixpkgs.nixlore.dev> <24610.rc110948738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24610#discussion_r110987301
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -2,4 +2,22 @@ rec {
> [...]
> +  #
> +  # `parsed` is inferred from args, both because there are two options with one
> +  # clearly prefered, and to prevent cycles. A simpler fixed point where the RHS
> +  # always just used `final.*` would fail on both counts.
> +  elaborate = args: let
> +    final = {
> +      # Prefer to parse `config` as it is strictly more informative.
> +      parsed = parse.mkSystemFromString (if args ? config then args.config else args.system);

It's an LLVM target triple. The name is unfortunate but not my choice. See the code block in https://nixos.org/wiki/CrossCompiling#Cross-compiling_in_practice for example.
