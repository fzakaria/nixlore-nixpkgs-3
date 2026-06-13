From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxcnc: module init
Date: Sat, 13 Jun 2026 22:36:13 +0000
Message-ID: <513364.rc3408703297@nixpkgs.nixlore.dev>
In-Reply-To: <513364.rc3408675040@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev> <513364.rc3408675040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#discussion_r3408703297
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260613223613.oGLafQngYRWVQgmC71uL_yIZK1K53CxFa-eVis0jf00@z>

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

Support for that landed only recently, in https://github.com/LinuxCNC/linuxcnc/pull/4111 . With the next stable release, we can consider adding it. However, until now, only `iptables` is supported by the hm2 driver. It really just `popen("iptables ...")`.
