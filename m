From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Platform normalization
Date: Mon, 25 Sep 2017 06:29:48 +0000
Message-ID: <24610.rc140696840@nixpkgs.nixlore.dev>
In-Reply-To: <24610.rc110948738@nixpkgs.nixlore.dev>
References: <24610@nixpkgs.nixlore.dev> <24610.rc110948738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24610#discussion_r140696840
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

https://web.archive.org/web/20160322211219/https://nixos.org/wiki/CrossCompiling

I'm all for improving the name but we must be careful as this is a public interface to how Nixpkgs is instantiated.

Also, while I follow LLVM most closely, other tools use these too.
