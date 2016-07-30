From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mopidy service should run `mopidy local scan` on startup
Date: Sat, 30 Jul 2016 17:50:33 +0000
Message-ID: <17384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17384
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If the `local` backend is enabled, mopidy will complain with a message like this:

```
Jul 30 19:47:16 nova-nixos mopidy[27043]: INFO     Starting Mopidy audio
Jul 30 19:47:16 nova-nixos mopidy[27043]: INFO     Starting Mopidy backends: StreamBackend, M3UBackend, FileBackend, LocalBackend, SoundCloudBackend, YouTubeBackend
Jul 30 19:47:16 nova-nixos mopidy[27043]: INFO     No local library metadata cache found at /var/lib/mopidy/.local/share/mopidy/local/library.json.gz. Please run `mopidy local scan` to index your local music library. If you do not have a local music collection, you can disable the local backend to hide this message.
Jul 30 19:47:16 nova-nixos mopidy[27043]: INFO     Loaded 0 local tracks using json
```

We need a good way to detect whether or not the user is using the `local` backend, and set the service to run that command before starting up. Any thoughts on how to detect that configuration?
### Steps to reproduce

Enable the `local` backend in your mopidy configuration:

``` nix
  services.mopidy = {
    enable = true;
    configuration = ''
      [local]
      media_dir = /tmp/music
    '';
    extensionPackages = with pkgs; [
      mopidy-musicbox-webclient
      mopidy-soundcloud
      mopidy-spotify
      mopidy-youtube
    ];
  };
```
## Technical details
- System: 16.09pre85931.125ffff (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: same as nixos version

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17384
