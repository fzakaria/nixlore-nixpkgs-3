From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublimeMerge: init at 1058
Date: Wed, 26 Sep 2018 07:58:23 +0000
Message-ID: <47378.rc220460522@nixpkgs.nixlore.dev>
In-Reply-To: <47378.patch.8b8cf2453796@nixpkgs.nixlore.dev>
References: <47378@nixpkgs.nixlore.dev> <47378.patch.8b8cf2453796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47378#discussion_r220460522
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sublime-merge/common.nix b/pkgs/development/tools/sublime-merge/common.nix
> @@ -0,0 +1,87 @@
> [...]
> +    cat > $out/bin/smerge <<-EOF
> +    #!/bin/sh
> +    exec $sublimeMerge/sublime_merge "\$@"
> +    EOF
> +    chmod +x $out/bin/smerge
> +
> +    ln $out/bin/smerge $out/bin/sublime_merge
> +    ln $out/bin/smerge $out/bin/sublimeMerge

Why not just wrap to `$out/bin/sublime_merge` directly and then do the hard link?
