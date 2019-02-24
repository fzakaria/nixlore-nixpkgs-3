From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Sun, 24 Feb 2019 05:02:45 +0000
Message-ID: <56227.rc259603708@nixpkgs.nixlore.dev>
In-Reply-To: <56227.patch.a043d6af4406@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev> <56227.patch.a043d6af4406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#discussion_r259603708
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -0,0 +1,204 @@
> [...]
> +
> +      noGraphics = mkUse {
> +        default = use.headless;
> +        description = "Whether to build nixpkgs without support for any graphical toolkits.";
> +      };
> +
> +      X = mkUse {
> +        feature = "X11";

It's a bit weird to have one `feature` attribute getting put into `Whether to enable ${args.feature} support for nixpkgs packages.`, accepts values like "X11", and another `feature` attribute getting put into `Whether to ${args.feature} while evaluating nixpkgs.`, accepting values like "run foobar". It might make sense to give them a different name, the latter one could be renamed to `action`.

In addition I fear it might end up like `mkEnableOption "foo"` where people don't know that `Whether to enable ${arg}.` gets put around their argument. But I guess writing such config options isn't as common as NixOS modules.
