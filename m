From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sublime-merge: init at 1107
Date: Fri, 05 Apr 2019 05:35:08 +0000
Message-ID: <58994.rc272449097@nixpkgs.nixlore.dev>
In-Reply-To: <58994.patch.148119b9a663@nixpkgs.nixlore.dev>
References: <58994@nixpkgs.nixlore.dev> <58994.patch.148119b9a663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58994#discussion_r272449097
X-GitHub-Login: worldofpeace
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

I tend to not use `ls` in scripts ever.

Using substring removal and a glob would be better.
```
for directory in $sublime_merge/Icon/*; do
  size=''${directory##*/}
  mkdir -p "$out/share/icons/hicolor/$size/apps";
  cp "$sublime_merge/Icon/$size/sublime-merge.png" "$out/share/icons/hicolor/$size/apps";
done
```

##### we need the `''` to escape the `$` btw
