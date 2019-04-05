From: "zookatron" <zookatron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sublime-merge: init at 1107
Date: Fri, 05 Apr 2019 23:50:44 +0000
Message-ID: <58994.rc272772287@nixpkgs.nixlore.dev>
In-Reply-To: <58994.rc272727099@nixpkgs.nixlore.dev>
References: <58994@nixpkgs.nixlore.dev> <58994.rc272727099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58994#discussion_r272772287
X-GitHub-Login: zookatron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sublime-merge/common.nix b/pkgs/applications/version-management/sublime-merge/common.nix
> @@ -0,0 +1,105 @@
> [...]
> +    makeWrapper "$sublime_merge/sublime_merge" "$out/bin/sublime_merge"
> +    ln -s "$out/bin/sublime_merge" "$out/bin/smerge"
> +    mkdir -p "$out/share/applications"
> +    substitute "$sublime_merge/sublime_merge.desktop" "$out/share/applications/sublime_merge.desktop" --replace "/opt/sublime_merge/sublime_merge" "$out/bin/sublime_merge"
> +    for directory in $sublime_merge/Icon/*; do
> +      size=$(basename $directory)
> +      mkdir -p "$out/share/icons/hicolor/$size/apps"
> +      cp "$sublime_merge/Icon/$size/sublime-merge.png" "$out/share/icons/hicolor/$size/apps"

Yeah, I guess it would make sense to prefer symlinks over copying files wherever possible. I actually mostly copied that particular section from [the Sublime Text 2 derivation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/sublime/2/default.nix) which I thought was pretty much the standard way of doing things but I can see now that other packages often use symlinks instead for icons. I've fixed this issue in my most recent update to my branch.
