From: "ptman" <ptman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alsa: allow 'sound.mediaKeys.enable' to work even when 'hardware.pulseaudio.enable' is used
Date: Thu, 05 Nov 2020 12:58:45 +0000
Message-ID: <67227.rc518031130@nixpkgs.nixlore.dev>
In-Reply-To: <67227.patch.25559ac82a06@nixpkgs.nixlore.dev>
References: <67227@nixpkgs.nixlore.dev> <67227.patch.25559ac82a06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67227#discussion_r518031130
X-GitHub-Login: ptman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/actkbd.nix b/nixos/modules/services/hardware/actkbd.nix
> @@ -6,18 +6,47 @@ let
> [...]
> +    enable = true;
> +    restartIfChanged = true;
> +    unitConfig = {
> +      Description = "actkbd on %I";
> +      ConditionPathExists = "%I";
> +    };
> +    serviceConfig = {
> +      Type = "forking";

I believe forking could be changed to simple and -D removed from the ExecStart -line.
