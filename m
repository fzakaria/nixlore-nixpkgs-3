From: "Melkor333" <Melkor333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcfly: init at v0.3.1
Date: Tue, 01 Jan 2019 16:38:34 +0000
Message-ID: <52940.rc244642148@nixpkgs.nixlore.dev>
In-Reply-To: <52940.rc244506743@nixpkgs.nixlore.dev>
References: <52940@nixpkgs.nixlore.dev> <52940.rc244506743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52940#discussion_r244642148
X-GitHub-Login: Melkor333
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

There is also an [entry in the nixpkgs manual](https://nixos.org/nixpkgs/manual/#sec-shell-helpers). And weirdly enough autojump doesn't have this script anymore, 47aceb0 removed it.

> Maybe also combine these approaches and have a standard bash setup script that creates a function for the for p in $NIX_PROFILES thing.

Creating a shell setup script makes sense. I just don't get exactly what you mean with `..that creates a function...`. What kind of function do you mean, what should it do?

What I could think of is a script called something like `nix-source` which looks similar to [this autojump script](https://github.com/wting/autojump/blob/master/bin/autojump.sh), except it also takes a `$package` argument like `nix-source fzf` to know which sourceable it should load and goes through a `for p in $NIX_PROFILES` loop to find the file.
