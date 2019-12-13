From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.xserver.imwheel: add module
Date: Fri, 13 Dec 2019 12:44:22 +0000
Message-ID: <71052.rc357628090@nixpkgs.nixlore.dev>
In-Reply-To: <71052.rc346078979@nixpkgs.nixlore.dev>
References: <71052@nixpkgs.nixlore.dev> <71052.rc346078979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71052#discussion_r357628090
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

Thanks @Infinisil for the feedback. I've incorporate this change. just few remarks:

- I've add space behind `bin/imwheel` because I don't think escapeShellArgs do that. Let me know if that's not right.
- There is still the pkill on `ExecStop`. With these additional changes it might make sense to incorporate even [change to Simple type](https://github.com/NixOS/nixpkgs/pull/71052#issuecomment-544270064) - depends of if we want to try to protect user from shooting him/herself in foot (multiple --detach arguments case) or we want to make assumption default is good and if someone overrides it by combination of extraOptions then it's his/her thing to deal with.
- I've retested changes with `nixos-rebuild -I ....`
