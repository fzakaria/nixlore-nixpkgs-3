From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add a "hardened" profile
Date: Thu, 06 Apr 2017 16:41:36 +0000
Message-ID: <24680.rc110210867@nixpkgs.nixlore.dev>
In-Reply-To: <24680.patch.8f16111ddfe5@nixpkgs.nixlore.dev>
References: <24680@nixpkgs.nixlore.dev> <24680.patch.8f16111ddfe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24680#discussion_r110210867
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/hardened.nix b/nixos/modules/profiles/hardened.nix
> @@ -0,0 +1,35 @@
> [...]
> +  security.apparmor.enable = mkDefault true;
> +
> +  # Restrict ptrace() usage to processes with a pre-defined relationship
> +  # (e.g., parent/child)
> +  boot.kernel.sysctl."kernel.yama.ptrace_scope" = mkOverride 500 1;
> +
> +  # Prevent replacing the running kernel image w/o reboot
> +  boot.kernel.sysctl."kernel.kexec_load_disabled" = mkDefault true;

I am curious what is the reasoning behind this setting? Loading new kernel modules is still allowed, right?
