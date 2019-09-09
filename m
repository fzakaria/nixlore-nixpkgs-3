From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos-option C++ rewrite with --all
Date: Mon, 09 Sep 2019 17:02:27 +0000
Message-ID: <68193.rc322351878@nixpkgs.nixlore.dev>
In-Reply-To: <68193.patch.1e7985942b4f@nixpkgs.nixlore.dev>
References: <68193@nixpkgs.nixlore.dev> <68193.patch.1e7985942b4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68193#discussion_r322351878
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-option/nixos-option.cc b/nixos/modules/installer/tools/nixos-option/nixos-option.cc
> @@ -0,0 +1,599 @@
> [...]
> +            all = true;
> +        } else if (*arg == "--path") {
> +            path = nix::getArg(*arg, arg, end);
> +        } else if (*arg == "--options_expr") {
> +            options_expr = nix::getArg(*arg, arg, end);
> +        } else if (*arg == "--config_expr") {
> +            config_expr = nix::getArg(*arg, arg, end);
> +        } else if (!arg->empty() && arg->at(0) == '-') {

Maybe unrecognised options should be passed onto nix itself, e.g. to enable pure evaluation, set tarball ttl (when having URLs on the NIX_PATH for instance), or set `system` (to evaluate foreign-arch systems).
