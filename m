From: "Coda-Coda" <Coda-Coda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-wayland cannot be started if it is already running
Date: Fri, 13 Aug 2021 04:57:59 +0000
Message-ID: <87895.c898191204@nixpkgs.nixlore.dev>
In-Reply-To: <87895@nixpkgs.nixlore.dev>
References: <87895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87895#issuecomment-898191204
X-GitHub-Login: Coda-Coda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was having a related issue, where links clicked in vscodium were causing the same issue. After some pain here was my solution in the end in case it helps anyone:

## Relevant parts of `home.nix` (see [home-manager](https://github.com/nix-community/home-manager))
```nix
let
  myFirefox = (firefox.overrideAttrs (_: { desktopItem =
    makeDesktopItem {
          name = "firefox";
          exec = "env MOZ_ENABLE_WAYLAND=1 MOZ_DBUS_REMOTE=1 firefox %u";
          icon = "firefox";
          comment = "";
          desktopName = "Firefox";
          genericName = "Web Browser";
          categories = "Network;WebBrowser;";
          mimeType = lib.concatStringsSep ";" [
            "text/html"
            "text/xml"
            "application/xhtml+xml"
            "application/vnd.mozilla.xul+xml"
            "x-scheme-handler/http"
            "x-scheme-handler/https"
            "x-scheme-handler/ftp"
          ];
        };
    }));
in
{
  home.packages = with pkgs; [
    myFirefox
  ];
    xdg.mimeApps.enable = true;
    xdg.mimeApps.defaultApplications = 
  {
    # Add other defaults here too
    "text/html" = [ "firefox.desktop" ];
    "text/xml" = [ "firefox.desktop" ];
    "application/xhtml+xml" = [ "firefox.desktop" ];
    "application/vnd.mozilla.xul+xml" = [ "firefox.desktop" ];
    "x-scheme-handler/http" = [ "firefox.desktop" ];
    "x-scheme-handler/https" = [ "firefox.desktop" ];
    "x-scheme-handler/ftp" = [ "firefox.desktop" ];
  };
}
```
