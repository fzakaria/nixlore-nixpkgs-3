From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos-option C++ rewrite with --all
Date: Mon, 16 Sep 2019 17:37:50 +0000
Message-ID: <68193.rc324799214@nixpkgs.nixlore.dev>
In-Reply-To: <68193.rc322351878@nixpkgs.nixlore.dev>
References: <68193@nixpkgs.nixlore.dev> <68193.rc322351878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68193#discussion_r324799214
X-GitHub-Login: chkno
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

I think this happens already by virtue of using `nix::LegacyArgs` and/or `nix::MixEvalArgs` above.  I observe that I can pass `-I nixpkgs=/some/other/path` to make it read the package definitions from elsewhere, even though there is no explicit handling of `-I` here.  (In fact, this is super-useful when used as `diff -u <(nixos-option --all) <(nixos-option --all -I nixpkgs=/some/other/path)`)
