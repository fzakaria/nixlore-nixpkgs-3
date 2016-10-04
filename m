From: "aske" <aske@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Screen tearing with DRI3 enabled on Intel
Date: Tue, 04 Oct 2016 18:32:03 +0000
Message-ID: <19231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19231
X-GitHub-Login: aske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

There's screen tearing on Macbook Air 6,2 after PR (https://github.com/NixOS/nixpkgs/pull/18717) which enables DRI3 by default.

Problem seems to go away after explicitly enabling DRI2 in `services.xserver.deviceSection`:

```
      videoDrivers = [ "intel" ];
      deviceSection = ''
        Option "DRI" "2"
      '';
      useGlamor = true;
```

Is there a widespread improvement with tearing problems after enabling DRI3 by default?
Would it be better to default DRI2 or add a note somewhere instead (or ask upstream guys)?

If anyone feels like it -- please test if you see how things change if you use DRI2 and DRI3 and comment here.
### Steps to reproduce
1. Update to the current nixos-unstable on MBA mid 2013.
2. Open  https://en.wikipedia.org/wiki/October_4 in firefox or qutebrowser and try scrolling.
3. Observe gruesome tearing.
## Technical details
- System: 17.03.git.adfcc2d (Gorilla)
- Nix version: 1.11.4
- Nixpkgs version: 17.03.git.adfcc2d

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19231
