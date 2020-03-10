From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fuse doesn't work in appimage runned via appimage-run
Date: Tue, 10 Mar 2020 15:57:47 +0000
Message-ID: <81208.c597165596@nixpkgs.nixlore.dev>
In-Reply-To: <81208@nixpkgs.nixlore.dev>
References: <81208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81208#issuecomment-597165596
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oki i found the src.url then i make a quick expression for this interesting use case. btw i've some more priority to fix in appimage right now (fixing argument passing then exec hook so we can debug that tool), if your interesting to be the manager of that later (if my PR is merge). I found the url with "simple mass downloader" firefox addon with export selected item to file.

btw interesting thread here https://superuser.com/questions/1315199/change-default-mount-point-of-pcloud

```
  pcloud = buildAppImage rec {
      pname = "pcloud";
      version = "1.7.2";
      extraPkgs = pkgs: with pkgs; [ at-spi2-core hicolor-icon-theme gsettings-desktop-schemas fuse ]; #fuse3
      profile = ''
        export LC_ALL=C.UTF-8
        export XDG_DATA_DIRS=${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_DATA_DIRS
      '';
      src = fetchurl {
        url = "https://p-par1.pcloud.com/cBZetST9hZtTO10SZZZm2yfa7Z2ZZnm5ZkZVcA5VZAkZJFZL5ZqZlJZ5XZX0Z2JZpFZ6JZ9XZG5Z5kZg5Z1EnhkZB1zEnYecd5SOvvU5sxCGhResxlKX/pcloud";
        sha256 = "37e15e46f3c5fb6958c22c752050f4effc096745afb3c4f6a97a5c98607bfbe6";
      };
      meta.description = "Decentralized Social Sharing Network";
  };
```
