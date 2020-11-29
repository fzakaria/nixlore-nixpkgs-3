From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/exwm: allow custom Emacs load script
Date: Sun, 29 Nov 2020 02:33:27 +0000
Message-ID: <62104.rc532132867@nixpkgs.nixlore.dev>
In-Reply-To: <62104.patch.47aa44ba3768@nixpkgs.nixlore.dev>
References: <62104@nixpkgs.nixlore.dev> <62104.patch.47aa44ba3768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62104#discussion_r532132867
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/exwm.nix b/nixos/modules/services/x11/window-managers/exwm.nix
> @@ -19,6 +19,18 @@ in
>    options = {
>      services.xserver.windowManager.exwm = {
>        enable = mkEnableOption "exwm";
> +      loadScript = mkOption {

I think this is slightly more accurate, and will probably avoid some confusion.

Not to mention it's more aligned with other "init" options (e.g. `programs.zsh.loginShellInit`)
```suggestion
      loadScriptInit = mkOption {
```
