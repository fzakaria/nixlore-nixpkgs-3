From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ntp subsystem tweaks
Date: Thu, 12 Sep 2019 15:47:00 +0000
Message-ID: <68516.rc323816453@nixpkgs.nixlore.dev>
In-Reply-To: <68516.rc323571050@nixpkgs.nixlore.dev>
References: <68516@nixpkgs.nixlore.dev> <68516.rc323571050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68516#discussion_r323816453
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
> @@ -115,7 +116,7 @@ in
>  
>          unitConfig.ConditionCapability = "CAP_SYS_TIME";
>          serviceConfig =
> -          { Type = "forking";
> +          { Type = "simple";

No, it will fork just fine, and works today -- this change is not a functional change, just a "stylistic" one for simplification. And IIRC it means Chrony dumps a bit more output to the `journald` log by default when it starts since it no longer forks earlier.

(I, at least, always find foreground mode simpler to reason about, and it has one advantage I have used -- it means I can run `systemd cat chronyd` and copy/paste the direct command line for `ExecStart=` directly into my terminal when debugging, without having it annoyingly fork from my terminal. I admit this is an exceedingly dumb reason, though.)
