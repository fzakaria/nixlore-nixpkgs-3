From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Darwin ffmpeg
Date: Fri, 18 Mar 2016 22:54:02 +0000
Message-ID: <14036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14036
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- Built on platform(s)
  - [ ] OS X
###### More

The three commits here are a journey I went through to get camera input working with ffmpeg on darwin.
- ffmpeg's build system does some checking of available include files that revealed the problem with AVFoundation. This is not an issue with the headers on my 10.11 system, so it is a temporary fix.
- I may have misunderstood the `cf-private/setup-hook.sh` as it didn't make sense to me as it was
- The `install_name_tool` idea implemented in `ffmpeg-full/default.nix` is thanks to @pikajude . I spent two days trying alternatives, none of which worked, before catching him on IRC. It's ugly, but I do not know how to avoid it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14036
base-commit: 16e2dd9a72120d0a6f8c388a623b9b1c0cd7074a
