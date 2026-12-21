From: "naderhaj" <naderhaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jellyfin-mpv-shim: support darwin
Date: Mon, 21 Dec 2026 09:14:25 +0000
Message-ID: <604033.r6437528137@nixpkgs.nixlore.dev>
In-Reply-To: <604033@nixpkgs.nixlore.dev>
References: <604033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604033#pullrequestreview-6437528137
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221091425.QBI2REwlxBMez9HPUveRIwoL0iznw_tnGL_cMG4NzQs@z>

Approved.

Built with `nixpkgs-review` and ran it on `aarch64-darwin`.

```
$ nix run nixpkgs#nixpkgs-review -- pr 604033
$ R=./results/jellyfin-mpv-shim-aarch64-darwin
$ $R/bin/jellyfin-mpv-shim
[    INFO] player: Using external mpv playback backend.
[ WARNING] mpvtk_browser.ui: mpvtk browser: no servers configured; showing login
[    INFO] tray: System tray is up.
```

The login window opened and the tray icon showed up in the menu bar.
The config was written to `~/.config/jellyfin-mpv-shim`, and nothing was created in `~/Library/Application Support`.

Not blocking: server auto-discovery fails on darwin.

```
[   ERROR] JELLYFIN.jellyfin_apiclient_python.discovery: Could not send the server discovery query
OSError: [Errno 49] Can't assign requested address
```

Reviewed-by: naderhaj <naderhaj@users.noreply.github.com>
