From: "navilan" <navilan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpd 0.20 has a crashing bug - 0.20.4 has the fix.
Date: Thu, 02 Feb 2017 12:47:29 +0000
Message-ID: <22368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22368
X-GitHub-Login: navilan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

MPD 0.20 crashes with error:

```
mpd: src/filter/plugins/ChainFilterPlugin.cxx:58: void ChainFilter::Append(const char*, Filter*): Assertion `out_audio_format.IsValid()' failed.
```

### Steps to reproduce

1. Ensure mpd server is running
2. Try to play using any method
3. mpd crashes

See: 
https://bugs.musicpd.org/view.php?id=4618

## Technical details

* System: NixOS: 16.09
* Nix version: 1.11.6
* Nixpkgs version: 17.03pre99759.f66d782

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22368
