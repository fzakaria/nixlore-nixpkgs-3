From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] DisplayLink driver and module
Date: Sat, 27 Aug 2016 18:50:14 +0000
Message-ID: <18041.c242934173@nixpkgs.nixlore.dev>
In-Reply-To: <18041@nixpkgs.nixlore.dev>
References: <18041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18041#issuecomment-242934173
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested by cherry-picking onto nixos-16.03. Gnome still isn't recognizing an external display.

Journalctl output when connecting a monitor:

```
Aug 27 14:48:31 renzo kernel: evdi: [D] evdi_painter_connect:433 (dev=-1) Connected with           (null)
Aug 27 14:48:31 renzo kernel: evdi: [D] evdi_detect:69 (dev=1) Painter is connected
Aug 27 14:48:31 renzo kernel: evdi: [D] evdi_detect:69 (dev=1) Painter is connected
Aug 27 14:48:31 renzo kernel: evdi: [D] evdi_painter_get_edid_copy:186 (dev=1) 00 ff ff
```

Then after unplugging:

```
Aug 27 14:49:38 renzo kernel: evdi: [D] evdi_painter_disconnect:483 (dev=1) Disconnected from ffff880037728a00
Aug 27 14:49:38 renzo kernel: evdi: [D] evdi_detect:72 Painter is disconnected
Aug 27 14:49:38 renzo kernel: evdi: [W] evdi_painter_disconnect:462 (dev=-1) An unknown connection to ffff880037728a00 tries to close us
Aug 27 14:49:38 renzo kernel: evdi: [W] evdi_painter_disconnect:463  - ignoring
Aug 27 14:49:38 renzo kernel: evdi: [D] evdi_detect:72 Painter is disconnected
```
