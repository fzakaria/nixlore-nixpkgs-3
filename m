From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trying to package Manager.io
Date: Thu, 25 Dec 2025 07:49:16 +0000
Message-ID: <30926.c3691092633@nixpkgs.nixlore.dev>
In-Reply-To: <30926@nixpkgs.nixlore.dev>
References: <30926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30926#issuecomment-3691092633
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a generated ManagerDesktop version that I haven't tried, someone else can package this into nixpkgs and test it.

```nix
{ lib
, fetchurl
, appimageTools
, makeDesktopItem
}:

let
  pname = "manager-io";
  # Manager releases are very frequent; pin an explicit version for reproducibility.
  # Example version/hash below taken from GitHub releases listing. :contentReference[oaicite:2]{index=2}
  version = "25.12.18.3151";

  src = fetchurl {
    url = "https://github.com/Manager-io/Manager/releases/download/${version}/Manager-x86_64.AppImage";
    hash = "sha256-j8MjgpBtVGwKcqsiIcRPsjkNItSBWjD9D9hQiQgwXnE=";
  };

  desktopItem = makeDesktopItem {
    name = "manager";
    desktopName = "Manager";
    comment = "Accounting software";
    exec = "manager %U";
    icon = "manager";
    categories = [ "Office" "Finance" ];
  };

  appimageContents = appimageTools.extractType2 { inherit pname version src; };
in
appimageTools.wrapType2 {
  inherit pname version src;

  # If you hit missing-lib issues at runtime, you can add e.g.:
  # extraPkgs = pkgs: with pkgs; [ gtk3 webkitgtk icu ];

  extraInstallCommands = ''
    # Stable CLI name (so Exec=manager works)
    ln -s "$out/bin/${pname}" "$out/bin/manager"

    # Desktop entry
    mkdir -p "$out/share/applications"
    cp ${desktopItem}/share/applications/*.desktop "$out/share/applications/"

    # Best-effort icon extraction from AppImage
    mkdir -p "$out/share/pixmaps"
    icon="$(find ${appimageContents} -type f \( -iname '*manager*.png' -o -iname '*Manager*.png' \) | head -n1)"
    if [ -n "$icon" ]; then
      install -m444 "$icon" "$out/share/pixmaps/manager.png"
    fi
  '';

  meta = with lib; {
    description = "Manager.io Desktop Edition (free accounting software)";
    homepage = "https://www.manager.io/";
    # Manager is proprietary/freeware; nixpkgs typically marks this unfree.
    license = licenses.unfree;
    platforms = [ "x86_64-linux" ];
    mainProgram = "manager";
    sourceProvenance = [ sourceTypes.binaryNativeCode ];
  };
}
```
