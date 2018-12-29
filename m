From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcfly: init at v0.3.1
Date: Sat, 29 Dec 2018 19:26:31 +0000
Message-ID: <52940.rc244506743@nixpkgs.nixlore.dev>
In-Reply-To: <52940.patch.a75e25b91978@nixpkgs.nixlore.dev>
References: <52940@nixpkgs.nixlore.dev> <52940.patch.a75e25b91978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52940#discussion_r244506743
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mcfly/default.nix b/pkgs/tools/misc/mcfly/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  postInstall = ''
> +    cat <<SCRIPT > $out/bin/mcfly-share
> +    #!/bin/sh
> +    # Run this script to find the mcfly shared folder where all the shell
> +    # integration scripts are living.
> +    echo $out/share/mcfly
> +    SCRIPT
> +    chmod +x $out/bin/mcfly-share

I don't see any point in this. Unless you need this there's no point in copying it from other packages.
