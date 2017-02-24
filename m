From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] earlyoom service: init
Date: Fri, 24 Feb 2017 17:52:34 +0000
Message-ID: <23135.rc102994787@nixpkgs.nixlore.dev>
In-Reply-To: <23135.patch.db30cff50008@nixpkgs.nixlore.dev>
References: <23135@nixpkgs.nixlore.dev> <23135.patch.db30cff50008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23135#discussion_r102994787
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/earlyoom.nix b/nixos/modules/services/system/earlyoom.nix
> @@ -0,0 +1,96 @@
> [...]
> +      serviceConfig = {
> +        StandardOutput = "null";
> +        StandardError = "syslog";
> +        ExecStart = ''
> +          ${pkgs.earlyoom}/bin/earlyoom \
> +          -m ${toString ecfg.freeMemThreshold} \
> +          -s ${toString ecfg.freeSwapThreshold} \
> +          ${if ecfg.useKernelOOMKiller then "-k" else ""} \

`if cond then str else "" = optionalString cond str`.
