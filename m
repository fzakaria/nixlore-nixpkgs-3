From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zsh completion/fpath not set in mosh/tmux
Date: Tue, 18 Feb 2020 13:26:10 +0000
Message-ID: <80437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80437
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When using mosh/tmux `/etc/zshenv` is first read by the login shell
that spawns mosh-server, which sets `__ETC_ZSHENV_SOURCED=1`.
The actual user shell spawned by mosh will therefor ignore this file and not set its fpath. For that reason all system provided completion functions are ignored.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80437
