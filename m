From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Segfault importing certificates from "darwin.security_tool"
Date: Mon, 09 Apr 2018 06:17:55 +0000
Message-ID: <38633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38633
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can consistently get a segfault with "security_tool" in Nixpkgs on MacOS High Sierra. Here is a reproduction of it:

```
$ nix-shell -p darwin.security_tool --run "security import $CERT"
/private/var/folders/l4/v2k_52x55r3_bf4cty3g4bg00000gn/T/nix-shell-19546-0/rc: line 1: 22865 Segmentation fault: 11  security import profile.el
```

CERT can be any valid or invalid certificate and will produce the same results. Most likely it has something to do with mixing libSystem and other frameworks together.

/cc @pikajude @copumpkin @LnL7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38633
