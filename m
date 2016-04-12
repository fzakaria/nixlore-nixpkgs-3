From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Any local users can talk to locally running X server by default
Date: Tue, 12 Apr 2016 11:41:41 +0000
Message-ID: <14623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14623
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Any local users can talk to locally running X server by default. That includes sending keyboard/mouse events, popping windows, etc.
### Steps to reproduce

Log in as `user2` into a host running an X server under `user1`, and run `nix-shell -p xorg.xmessage --command xmessage\ pwnd`

I think normally you should have to do something like `xauth merge ~user1/.Xauthority` before you're able to talk to `user1`'s X server.
## Technical details
- System: NixOS: nix-shell -p xorg.xmessage --command xmessage\ test
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09.git.d1a4b54

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14623
