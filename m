From: "CestDiego" <CestDiego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mopidy Can't find local directories "Local Media Dir does not exist"
Date: Wed, 22 Jul 2015 22:09:12 +0000
Message-ID: <8959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8959
X-GitHub-Login: CestDiego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have mopidy running as a service. but it gives me an error that doesn't make sense. I have this in my config

``` nix
    services.mopidy = {
        enable = true;
        configuration = ''
            [local]
            enabled = true
            media_dir = /home/jarvis/Music/mopidy
        '';
    };
```

Even though /home/jarvis/Music/mopidy exists and tried both having it to users `mopidy:mopidy` or `jarvis:users`

```
...
Jul 22 17:07:41 nixos mopidy[25977]: INFO     Disabled extensions: none
Jul 22 17:07:41 nixos mopidy[25977]: INFO     Starting Mopidy mixer: SoftwareMixer
Jul 22 17:07:41 nixos mopidy[25977]: INFO     Starting Mopidy audio
Jul 22 17:07:41 nixos mopidy[25977]: INFO     Starting Mopidy backends: StreamBackend, M3UBackend, LocalBackend
Jul 22 17:07:41 nixos mopidy[25977]: INFO     Loaded 0 M3U playlists from /var/lib/mopidy/.local/share/mopidy/m3u
Jul 22 17:07:41 nixos mopidy[25977]: WARNING  Local media dir /home/jarvis/Music/mopidy does not exist.
Jul 22 17:07:41 nixos mopidy[25977]: WARNING  Local media dir /home/jarvis/Music/mopidy does not exist.
Jul 22 17:07:41 nixos mopidy[25977]: INFO     Loaded 0 local tracks using json
Jul 22 17:07:41 nixos mopidy[25977]: INFO     Starting Mopidy core
Jul 22 17:07:41 nixos mopidy[25977]: INFO     Audio output set to "autoaudiosink"
Jul 22 17:07:41 nixos mopidy[25977]: INFO     Starting Mopidy frontends: MpdFrontend, HttpFrontend
Jul 22 17:07:41 nixos mopidy[25977]: INFO     MPD server running at [::ffff:127.0.0.1]:6600
Jul 22 17:07:41 nixos mopidy[25977]: INFO     HTTP server running at [::ffff:127.0.0.1]:6680
```

So I cannot make it work either way I try :( any help on this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8959
