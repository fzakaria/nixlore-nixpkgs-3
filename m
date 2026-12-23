From: "blurrq" <blurrq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zsh-fzf-tab: support for standart install paths
Date: Wed, 23 Dec 2026 15:54:15 +0000
Message-ID: <606529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606529
X-GitHub-Login: blurrq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/user-attachments/assets/8cb951c7-daa6-40ec-bbd0-df760a9a606e
```
final: prev: {

  zsh-fzf-tab = prev.zsh-fzf-tab.overrideAttrs (old: {
    postPatch = (old.postPatch or "") + ''
      ${final.findutils}/bin/find . -type f -exec ${final.gnused}/bin/sed -i -E \
        "s|\bgrep\b|${final.gnugrep}/bin/grep|g" {} +
    '';

    postInstall = (old.postInstall or "") + ''
      pluginDir="$out/share/zsh/plugins/zsh-fzf-tab"

      if [ -d "$out/share/fzf-tab" ] && [ ! -e "$pluginDir" ]; then
        mkdir -p "$out/share/zsh/plugins"
        mv "$out/share/fzf-tab" "$pluginDir"
      fi

      if [ -d "$pluginDir" ] && [ ! -e "$out/share/zsh-fzf-tab" ]; then
        ln -s zsh/plugins/zsh-fzf-tab "$out/share/zsh-fzf-tab"
      fi

      if [ -d "$pluginDir" ]; then
        for suffix in plugin.zsh zsh; do
          src="$pluginDir/fzf-tab.$suffix"
          dst="$pluginDir/zsh-fzf-tab.$suffix"

          if [ -f "$src" ] && [ ! -e "$dst" ]; then
            ln -s "fzf-tab.$suffix" "$dst"
          fi
        done
      fi
    '';
  });
```
https://github.com/user-attachments/assets/8b0915a0-8a02-4970-bdc7-4203c630be69

@diredocks @MiniHarinn

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606529
