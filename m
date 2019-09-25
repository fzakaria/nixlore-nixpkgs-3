From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/fancontrol: init
Date: Wed, 25 Sep 2019 11:15:20 +0000
Message-ID: <69398.rc328063551@nixpkgs.nixlore.dev>
In-Reply-To: <69398.patch.6765f049f2ab@nixpkgs.nixlore.dev>
References: <69398@nixpkgs.nixlore.dev> <69398.patch.6765f049f2ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69398#discussion_r328063551
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/fancontrol.nix b/nixos/modules/services/hardware/fancontrol.nix
> @@ -0,0 +1,39 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.fancontrol;
> +
> +in {
> +
> +  options.services.fancontrol = {

Maybe the hardware section is more appropriate?

```suggestion
  options.hardware.fancontrol = {
```
