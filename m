From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdris2: use python3 for #74295
Date: Thu, 28 Nov 2019 00:50:14 +0000
Message-ID: <74373.c559298981@nixpkgs.nixlore.dev>
In-Reply-To: <74373@nixpkgs.nixlore.dev>
References: <74373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74373#issuecomment-559298981
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The notifications work for me.

I created `mpd.conf`:
```
music_directory     "/home/jtojnar/Music"
playlist_directory  "/home/jtojnar/Music"
state_file          "/home/jtojnar/.cache/mpd/state"
sticker_file        "/home/jtojnar/.cache/mpd/sticker.sql"
user                "jtojnar"
group               "users"
```
Then ran `mkdir ~/.cache/mpd`, followed by `nix run -f '<nixpkgs>' mpd -c mpd mpd.conf`.

The already running `mpDris2` almost immediately shown “Reconnected” notification.

What desktop environment are you using. Do you have notification server running?
