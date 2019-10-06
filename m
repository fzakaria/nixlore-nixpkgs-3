From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leap-motion: init at 2.3.1
Date: Sun, 06 Oct 2019 11:34:43 +0000
Message-ID: <70522.rc331784381@nixpkgs.nixlore.dev>
In-Reply-To: <70522.patch.4eb5df74949d@nixpkgs.nixlore.dev>
References: <70522@nixpkgs.nixlore.dev> <70522.patch.4eb5df74949d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70522#discussion_r331784381
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/leap-motion.nix b/nixos/modules/hardware/leap-motion.nix
> @@ -0,0 +1,34 @@
> [...]
> +  cfg = config.hardware.leap-motion;
> +in {
> +  options.hardware.leap-motion = {
> +    enable = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = "Enables core software for the Leap Motion as well as udev rules for the device.";
> +    };

```suggestion
    enable = mkEnableOption "Core software for the Leap Motion as well as udev rules for the device";
```
