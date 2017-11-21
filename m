From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SDL2 wayland support appears broken
Date: Tue, 21 Nov 2017 12:24:32 +0000
Message-ID: <31895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31895
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

SDL2 fails to build, complaining of a missing wayland header.  This in turn, breaks ffmpeg3, which breaks a whole host of other stuff.  @gnidorah, I'm *guessing* that your b0d193f596d is the culprit, just because it added the wayland flag to SDL2; that may not be correct, but I'm hoping you're at least in a good position to fix the issue.

### Steps to reproduce

https://hydra.nixos.org/build/64495513/nixlog/1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31895
