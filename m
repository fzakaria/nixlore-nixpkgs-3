From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: A possible solution for screen tearing on nVidia
Date: Wed, 14 Feb 2018 21:11:24 +0000
Message-ID: <34977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34977
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is more of a request for feedback than a proper issue. If you're *not* using nVidia, then this issue is probably uninteresting.

## Issue description

A lot has been said about screen tearing on nvidia. "It won't be fixed until Wayland", or "This one weird flag will prevent it", or...

None of it ever works great, but it's possible I've found something that works. At a minimum, it's eliminated screen tearing for the specific configuration I'm running; which, after years spent attempting and failing to do, is a wonderful thing.

The particular solution is described in more detail in http://www.thelinuxrain.com/articles/got-tearing-with-proprietary-nvidia-try-this, but in short, to test it:

- Add https://github.com/Baughn/machine-config/blob/master/modules/nvidia.nix to configuration.nix
- Do something that would cause tearing. You may already have something in mind. If not, https://www.youtube.com/watch?v=5xkNy9gfKOg should work.

What I'd like to do is find out if this is a universal solution. If so, then I believe we should set that setting unconditionally -- as the article says, it's a miniscule drop in performance, in exchange for a much better experience. I can't confirm the overall usefulness without hearing back from other users, though.

### Steps to reproduce

Buy an nVidia card. Use the proprietary driver. Do essentially anything where tearing would be noticable.

This may not 'work' on KDE5 with the OpenGL compositor, but often it does. It's always worked on XFCE for me.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34977
