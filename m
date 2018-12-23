From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdr: revisited version of https://github.com/NixOS/nixpkgs/pull/32050
Date: Sun, 23 Dec 2018 17:52:59 +0000
Message-ID: <52686.rc243771523@nixpkgs.nixlore.dev>
In-Reply-To: <52686.patch.45986ec5873c@nixpkgs.nixlore.dev>
References: <52686@nixpkgs.nixlore.dev> <52686.patch.45986ec5873c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52686#discussion_r243771523
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/vdr.nix b/nixos/modules/services/hardware/vdr.nix
> @@ -0,0 +1,71 @@
> [...]
> +    };
> +  };
> +
> +  ###### implementation
> +
> +  config = mkIf cfg.enable {
> +    systemd.tmpfiles.rules = [
> +      "d ${cfg.videoDir} 0755 vdr vdr 0"

Sorry this should be -:

```
"d ${cfg.videoDir} 0755 vdr vdr -"
```
