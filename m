From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.xserver.imwheel: add module
Date: Thu, 14 Nov 2019 09:41:22 +0000
Message-ID: <71052.rc346210546@nixpkgs.nixlore.dev>
In-Reply-To: <71052.rc346078979@nixpkgs.nixlore.dev>
References: <71052@nixpkgs.nixlore.dev> <71052.rc346078979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71052#discussion_r346210546
X-GitHub-Login: turboMaCk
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

These defaults are based mostly on my experimentation because sadly running IMWheel without flags causes some issues

- `detach` is by default **true** so passing `--detach` toggles it so **it doesn't detach**. Which I believe makes more sense when it's ran as a service.
- `kill` meas that any already running IMWheel process will be killed when this one starts. I think this also make sense because otherwise result can be unpredictable
- `buttons 45` is passed because without this IMWheel breaks functionality of additional mouse buttons like back and forward (tested with Logitech and MAD Rat)

Using defaults make it still possible for user to easily overwrite those things. This is why there is a `pkill` https://github.com/NixOS/nixpkgs/pull/71052/files#diff-ea25b843a6681ed1b7711805ec769667R64 so in case `--detach` is not passed (and so process is detached) IMWheel is still killed when service stops. This is also related to this comment https://github.com/NixOS/nixpkgs/pull/71052#issuecomment-544270064 and my reaction https://github.com/NixOS/nixpkgs/pull/71052#issuecomment-544281927.

so TL;DR:

- `--detach` is to prevent detaching which imo makes more sense for a service
- `--buttons 45` is to avoid breaking addition mouse buttons with default settings (just `enable = true`)
- `--kill` is to avoid multiple IMWheel processes (whenever started manually or by systemd)
- `pkill` is used in cases someone overwrides defaults but doesn't pass `--detach` or `-d`

Which this in mind do you think want to change these defaults @Infinisil ?

EDIT: There is also no `--no-detach` flag available
EDIT: Passing some aruguments twice disables it so:

`imwheel -d -d` has same effect as `imwhell`
`imwheel -d -d -d` has same effect as `imwheel -d`

This makes it a bit more problematic to make some flags mandatory.
