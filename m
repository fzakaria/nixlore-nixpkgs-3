From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] linuxkit-builder
Date: Sat, 05 Jun 2021 19:33:25 +0000
Message-ID: <29628.rc646027533@nixpkgs.nixlore.dev>
In-Reply-To: <29628.patch.0d07dbe6a1de@nixpkgs.nixlore.dev>
References: <29628@nixpkgs.nixlore.dev> <29628.patch.0d07dbe6a1de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29628#discussion_r646027533
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/linuxkit-builder/default.nix b/pkgs/build-support/vm/linuxkit-builder/default.nix
> @@ -0,0 +1,412 @@
> [...]
> +
> +        (writeRunitForegroundService "sshd" ''
> +          #!/bin/sh
> +          exec ${pkgsLinux.openssh}/bin/sshd -D -e -f ${sshdConfig}
> +        '')
> +
> +        (writeRunitForegroundService "vpnkit-forwarder" ''
> +          #!/bin/sh

Please use /bin/bash because nixos /bin/sh is bash.
