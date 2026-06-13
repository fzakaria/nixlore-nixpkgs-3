From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxcnc: module init
Date: Sat, 13 Jun 2026 22:07:16 +0000
Message-ID: <513364.rc3408675040@nixpkgs.nixlore.dev>
In-Reply-To: <513364.patch.4723cb28b3b9@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev> <513364.patch.4723cb28b3b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#discussion_r3408675040
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260613220716.F0FppEdCXmWegRj_-9jEESPXIUNdbLe6ebxhdHba67Y@z>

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

Why iptables? What if people use nftables?
