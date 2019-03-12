From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway: Switch to 1.0
Date: Tue, 12 Mar 2019 13:07:53 +0000
Message-ID: <57414.rc264666800@nixpkgs.nixlore.dev>
In-Reply-To: <57414.patch.578fe3f5a02f@nixpkgs.nixlore.dev>
References: <57414@nixpkgs.nixlore.dev> <57414.patch.578fe3f5a02f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57414#discussion_r264666800
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sway.nix b/nixos/modules/programs/sway.nix
> @@ -28,22 +28,34 @@ let
> [...]
> +      Sway by executing "exec sway" on a TTY. Copy /etc/sway/config to
> +      ~/.config/sway/config to modify the default configuration. See
> +      https://github.com/swaywm/sway/wiki and "man 5 sway" for more information.
> +      Please have a look at the "extraSessionCommands" example for running
> +      programs natively under Wayland.
> +    '';
> +
> +    package = mkOption {

Is there a need for the `package` option or could we drop it? See #50476.
