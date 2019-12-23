From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vscode-remote.remote-ssh: init at 0.48.0
Date: Mon, 23 Dec 2019 04:36:25 +0000
Message-ID: <76202.rc360764005@nixpkgs.nixlore.dev>
In-Reply-To: <76202.patch.00de2acfb922@nixpkgs.nixlore.dev>
References: <76202@nixpkgs.nixlore.dev> <76202.patch.00de2acfb922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76202#discussion_r360764005
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/remote-ssh/default.nix b/pkgs/misc/vscode-extensions/remote-ssh/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  inherit (vscode-utils) buildVscodeMarketplaceExtension;
> +  
> +  # patch runs on remote machine hence use of which
> +  patch = ''
> +    f="/home/''$USER/.vscode-server/bin/''$COMMIT_ID/node"
> +    echo PATCH: replacing ''$f with ''$(which node)
> +    rm ''$f
> +    ln -s ''$(which node) ''$f

To solve the ubuntu problem, could this not only symlink node, if it is actually found on the remote host?
