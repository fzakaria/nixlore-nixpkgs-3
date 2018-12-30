From: "Melkor333" <Melkor333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcfly: init at v0.3.1
Date: Sun, 30 Dec 2018 12:41:08 +0000
Message-ID: <52940.rc244533096@nixpkgs.nixlore.dev>
In-Reply-To: <52940.rc244506743@nixpkgs.nixlore.dev>
References: <52940@nixpkgs.nixlore.dev> <52940.rc244506743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52940#discussion_r244533096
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

This is necessary. The comment is just a hint to know where I have it from. Mcfly and fzf are both ctrl+r replacements and thus a file needs to be sourced by bash to use them. This additional command shows the path to this bash script.

I can delete the comment if you think it is confusing.
