From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature Request: define firefox settings from about:config declaratively
Date: Wed, 28 Dec 2022 16:40:42 +0000
Message-ID: <21244.c1366781681@nixpkgs.nixlore.dev>
In-Reply-To: <21244@nixpkgs.nixlore.dev>
References: <21244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21244#issuecomment-1366781681
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or if you want to stick with Nixpkgs, you can override the [wrapper arguments](https://github.com/NixOS/nixpkgs/blob/fab9a5b367008dea29dc5c9d829a07f2b20773ea/pkgs/applications/networking/browsers/firefox/wrapper.nix#L26-L50):

```nix
pkgs.firefox.override (args: args // {
  cfg = args.cfg or {} // {
    enableGnomeExtensions = true;
  };

  extraPrefs = ''
    // Downloading random PDFs from http website is super annoing with this.
    lockPref("dom.block_download_insecure", false);

    // Always use XDG portals for stuff
    lockPref("widget.use-xdg-desktop-portal.file-picker", 1);

    // Enable userChrome.css
    lockPref("toolkit.legacyUserProfileCustomizations.stylesheets", true);

    // Avoid cluttering ~/Downloads for the “Open” action on a file to download.
    lockPref("browser.download.start_downloads_in_tmp_dir", true);
  '';
});
```
