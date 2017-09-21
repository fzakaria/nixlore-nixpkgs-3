From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] linuxkit-builder
Date: Thu, 21 Sep 2017 07:33:48 +0000
Message-ID: <29628.rc140167799@nixpkgs.nixlore.dev>
In-Reply-To: <29628.rc140167516@nixpkgs.nixlore.dev>
References: <29628@nixpkgs.nixlore.dev> <29628.rc140167516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29628#discussion_r140167799
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/linuxkit-builder/default.nix b/pkgs/build-support/vm/linuxkit-builder/default.nix
> @@ -0,0 +1,289 @@
> [...]
> +    #!/usr/bin/env bash
> +    if [[ \$EUID -ne 0 ]]; then
> +      echo "This script should be executed as root." 1>&2
> +      exit 1
> +    fi
> +    chown root $HOME/.nixpkgs/linuxkit-builder/key
> +    ssh-keygen -R '[localhost]:${hostPort}'
> +    ssh-keyscan -t ecdsa-sha2-nistp256 -p ${hostPort} localhost >> /var/root/.ssh/known_hosts

ecdsa-sha2-nistp256 seems to be the default on macOS. I'm happy to leave out the `-t` altogether though.
