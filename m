From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urxvtd service: init
Date: Thu, 06 Oct 2016 17:34:07 +0000
Message-ID: <19209.rc82241703@nixpkgs.nixlore.dev>
In-Reply-To: <19209.rc82140433@nixpkgs.nixlore.dev>
References: <19209@nixpkgs.nixlore.dev> <19209.rc82140433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19209#discussion_r82241703
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/urxvtd.nix b/nixos/modules/services/x11/urxvtd.nix
> @@ -0,0 +1,49 @@
> [...]
> +  options.services.urxvtd.enable = mkOption {
> +    type = types.bool;
> +    default = false;
> +    example = true;
> +    description = ''
> +      Enable urxvtd, the urxvt terminal daemon. To use urxvtd, first
> +      "export RXVT_SOCKET=/run/user/$(id -u)/urxvtd-socket" then run
> +      "urxvtc".

@Mic92 That's just always how systemd user services work. Are we sure it should be documented specially for each of them? Seems out of line with the systemd system services.
