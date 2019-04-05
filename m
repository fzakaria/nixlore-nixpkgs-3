From: "zookatron" <zookatron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sublime-merge: init at 1107
Date: Fri, 05 Apr 2019 16:07:44 +0000
Message-ID: <58994.rc272652538@nixpkgs.nixlore.dev>
In-Reply-To: <58994.rc272449097@nixpkgs.nixlore.dev>
References: <58994@nixpkgs.nixlore.dev> <58994.rc272449097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58994#discussion_r272652538
X-GitHub-Login: zookatron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sublime-merge/common.nix b/pkgs/applications/version-management/sublime-merge/common.nix
> @@ -0,0 +1,107 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p "$out/bin"
> +    makeWrapper "$sublime_merge/sublime_merge" "$out/bin/sublime_merge";
> +    ln -s "$out/bin/sublime_merge" "$out/bin/smerge";
> +    mkdir -p "$out/share/applications"
> +    substitute "$sublime_merge/sublime_merge.desktop" "$out/share/applications/sublime_merge.desktop" --replace "$sublime_merge/sublime_merge" "$out/bin/sublime_merge"
> +    for iconSize in $(ls "$sublime_merge/Icon"); do

Thanks for the feedback, I've fixed this.

Can you help me understand why it is good to avoid using ls? Doesn't it have reliable behavior, especially in a consistent environment like stdenv?

By the way I ended up using `$(basename $directory)` instead of `''${directory##*/}` because I am more familiar with it. Could you point me to some documentation where I can learn more about the `##*/` shell construct? I'm having trouble finding anything that describes how that works.
