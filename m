From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.xserver.imwheel: add module
Date: Thu, 14 Nov 2019 00:49:17 +0000
Message-ID: <71052.rc346078979@nixpkgs.nixlore.dev>
In-Reply-To: <71052.patch.7406c0af9820@nixpkgs.nixlore.dev>
References: <71052@nixpkgs.nixlore.dev> <71052.patch.7406c0af9820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71052#discussion_r346078979
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/imwheel.nix b/nixos/modules/services/x11/imwheel.nix
> @@ -0,0 +1,69 @@
> [...]
> +  {
> +    options = {
> +      services.xserver.imwheel = {
> +        enable = mkEnableOption "IMWheel service";
> +
> +        options = mkOption {
> +          type = types.listOf types.str;
> +          default = ["--detach" "--buttons 45" "--kill"];

I'd do some changes regarding this:
- If users set this to e.g. `["--buttons 45"]` they would override the `--detach` option (which actually should be called `--no-detach` or so anyways), so the service would fork off, which is not as nicely handled anymore then. So I suggest to add `--detach` unconditionally in the `ExecStart` to prevent this. I don't see any reason anybody would want to change that anyways.
- The name `options` is already an overloaded term from the module system, and with above change, `extraOptions` is more fitting, which is also the standard naming for such options.
- Unless I'm missing something, I don't see a reason `--buttons 45` should be passed by default. Same with `--kill` which doesn't make any sense here, or does it? So I'd just make `default = []` but put some examples in `example = [ "--debug" "--buttons 45" ]`
