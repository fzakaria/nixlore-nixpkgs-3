From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: fix inverted assertion
Date: Tue, 11 Dec 2018 21:29:12 +0000
Message-ID: <51836.c446368953@nixpkgs.nixlore.dev>
In-Reply-To: <51836@nixpkgs.nixlore.dev>
References: <51836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51836#issuecomment-446368953
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I interpret this correctly, if `config.services.xserver.displayManager.gdm.wayland` is false, the inverse would be true, so it would assume that I have wayland enabled when I don't judging by the message?

```
root in ~
➜ nixos-rebuild switch
building Nix...
building the system configuration...
error: while evaluating the attribute 'config.system.build.toplevel' at $HOME/Downloads/nixpkgs/nixos/modules/system/activation/top-level.nix:276:5:
while evaluating 'foldr' at $HOME/Downloads/nixpkgs/lib/lists.nix:39:20, called from $HOME/Downloads/nixpkgs/nixos/modules/system/activation/top-level.nix:140:12:
while evaluating 'fold'' at $HOME/Downloads/nixpkgs/lib/lists.nix:42:15, called from $HOME/Downloads/nixpkgs/lib/lists.nix:46:8:

Failed assertions:
- NVIDIA drivers don't support wayland
```
