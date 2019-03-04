From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cmus: MPRIS is disabled
Date: Mon, 04 Mar 2019 11:47:32 +0000
Message-ID: <56813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56813
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

cmus supports remote control via MPRIS, but that support is disabled on NixOS because systemd is not present as a native build input.

### Steps to reproduce

1. Run cmus
2. Play a song
3. Notice that there's no indication of the current song in, e.g., the GNOME notification drawer.

### Workaround

The following in an overlay works as expected:

```
cmus = super.cmus.overrideAttrs (oldAttrs: {
  nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ self.systemd ];
});
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56813
