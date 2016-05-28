From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cheese will not close once a video is recorded, causes spiked CPU usage.
Date: Sat, 28 May 2016 18:26:16 +0000
Message-ID: <15790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15790
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Once you take a video with cheese (as webm), a few strange things happen:
- No thumbnails for images or videos will load.
- Cheese will refuse to close without a 'kill/killall .cheese-wrapped'

Errors:

```
** (cheese:3543): WARNING **: Icon 'application-octet-stream' not present in theme gnome

(cheese:3543): GnomeDesktop-WARNING **: Unable to create loader for mime type application/octet-stream: Unrecognized image file format

(cheese:3543): GnomeDesktop-WARNING **: Error creating thumbnail for file:///home/sheenobu/videos/Webcam/2016-05-28-140931.webm: Unrecognized image file format

** (cheese:3543): WARNING **: could not generate thumbnail for /home/sheenobu/videos/Webcam/2016-05-28-140931.webm (application/octet-stream)
```
### Steps to reproduce
1. Record video in cheese.
2. Close cheese via 'Quit' button OR by closing the window

Check `ps aux | grep cheese` (cheese will still be running) and taking up 
quite a bit of CPU.

Normal behavior is returned once webm file is moved or deleted.
## Technical details

Cheese doesn't understand webm yet tries to record as webm. Then every attempt at loading the webm in the preview pane causes an error.

Maybe a dependency issue and we should depend on some webm support library? Or an upstream issue with Cheese itself?
- System: 16.09.1445.e9a8853 (Flounder); 16.03.885.15e7e6e (Emu)
- Nix version: nix-env (Nix) 1.11.4; nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09.1445.e9a8853; 16.03.885.15e7e6e
- Cheese version: 3.20.2; 3.18.1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15790
