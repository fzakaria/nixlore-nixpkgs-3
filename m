From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxcnc: module init
Date: Sat, 13 Jun 2026 22:37:15 +0000
Message-ID: <513364.rc3408704121@nixpkgs.nixlore.dev>
In-Reply-To: <513364.rc3408675040@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev> <513364.rc3408675040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#discussion_r3408704121
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260613223715.VMCxvhdTcDyd_WwDGxuuYjEk_kW1xG2Fgsodamtk6YY@z>

> diff --git a/nixos/modules/programs/linuxcnc.nix b/nixos/modules/programs/linuxcnc.nix
> @@ -0,0 +1,50 @@
> [...]
> +        };
> +      })
> +    );
> +
> +    # Make all LinuxCNC programs and required tools available
> +    environment.systemPackages = [
> +      cfg.package
> +      pkgs.iptables

In addition: with the specific use-case, one really turns the computer into an appliance whose primary use-case is CNC machine control. I think from a philosophical standpoint it is fine the firewall in question is dictated by LinuxCNC.
