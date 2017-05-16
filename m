From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to run an XFCE desktop in vncserver on NixOS?
Date: Tue, 16 May 2017 09:51:51 +0000
Message-ID: <25824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25824
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to run an xfce desktop on a NixOS machine for remote access via VNC. Is there a recommended way to do this?

So far I have installed tigervnc+xfdesktop+xfwm4 and written a `~/.vnc/xstartup` script that runs `xfdesktop &`. This does work but is very minimal: I have few desktop menu items, not all of them work, I have no panels, and I can't do things like recover windows that have been minimized.

I have tried installing more packages with `nix-env -iA nixos.xfce` but this is failing for me, on both stable and unstable channels, with confusing conflicts like https://gist.github.com/lukego/5bcea80e4ba371114f8510782bd4f659.

So I would like to at least extend my current setup with a more complete xfce environment. Better yet would be to have a nix expression to describe the whole environment instead of manually installing packages with `nix-env` and writing `~/.vnc/xstartup` by hand.

Any hot tips? :-)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25824
