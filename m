From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hydra.nixos.org serves broken manifests
Date: Sun, 01 Nov 2015 13:42:05 +0000
Message-ID: <10783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10783
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-channel --list
hydra http://hydra.nixos.org/jobset/hydra/trunk/channel/latest
nixos http://nixos.org/channels/nixos-unstable

$ nix-channel --update
downloading Nix expressions from ‘http://hydra.nixos.org/jobset/hydra/trunk/channel/latest/nixexprs.tar.xz’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   357  100   357    0     0   2345      0 --:--:-- --:--:-- --:--:--  2364
100  9020  100  9020    0     0  27964      0 --:--:-- --:--:-- --:--:-- 7654k
downloading Nix expressions from ‘http://nixos.org/releases/nixos/unstable/nixos-16.03pre71056.c44a593//nixexprs.tar.xz’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 6925k  100 6925k    0     0  5175k      0  0:00:01  0:00:01 --:--:-- 5180k
unpacking channels...
error: syntax error, unexpected UPDATE, at (string):1:177
cannot unpack the channels at /run/current-system/sw/bin/nix-channel line 169.
```

Is this a known problem?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10783
