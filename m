From: "actuallyevan" <actuallyevan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neatvnc: WebSocket handshake segfaults
Date: Tue, 29 Dec 2026 09:07:00 +0000
Message-ID: <608848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608848
X-GitHub-Login: actuallyevan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

After updating to nettle 4, wayvnc crashes whenever a browser connects. neatvnc needs three patches:

https://github.com/any1/neatvnc/commit/5b190f0fd9e6b0bfd32752a9115242f87ec36c59
https://github.com/any1/neatvnc/commit/f97805deaaea489a1c8c851324163a92a3125195
https://github.com/any1/neatvnc/commit/8e0d226064d05d8b090747e5876c8e6880798fcb

for nettle 4 to work, and nixpkgs only has one so far. With all three patches, I tested myself and can confirm it works. Claude helped me find the cause and wrote the steps to reproduce.

### Steps to reproduce

```bash
nix-shell -I nixpkgs=channel:nixos-unstable -p sway wayvnc curl --run '
  export XDG_RUNTIME_DIR=$(mktemp -d)
  WLR_BACKENDS=headless WLR_RENDERER=pixman sway -c /dev/null 2>/dev/null &
  sleep 3
  WAYLAND_DISPLAY=wayland-1 wayvnc -w 127.0.0.1 5933 &
  sleep 2
  curl -i -N -m 3 -H "Connection: Upgrade" -H "Upgrade: websocket" -H "Sec-WebSocket-Version: 13" -H "Sec-WebSocket-Key: dGhlIHNhbXBsZSBub25jZQ==" http://127.0.0.1:5933/
  swaymsg -s $XDG_RUNTIME_DIR/sway-ipc.*.sock exit
'
```

### Minimal reproducer

```nix

```

### Expected behaviour

wayvnc keeps running and the browser can connect without crash.

### Screenshots

_No response_

### Relevant log output

```console
curl: (52) Empty reply from server
Segmentation fault         (core dumped) WAYLAND_DISPLAY=wayland-1 wayvnc -w 127.0.0.1 5933
kernel: wayvnc[1300044]: segfault at 14 ip 00007393fd12aa0d sp 00007ffd53e762c8 error 6 in libnettle.so.9.0[38a0d,7393fd101000+31000]
```

### Additional context

- https://github.com/NixOS/nixpkgs/pull/598990
- https://github.com/any1/neatvnc/issues/177
- https://github.com/any1/neatvnc/commit/f97805deaaea489a1c8c851324163a92a3125195
- https://github.com/any1/neatvnc/commit/8e0d226064d05d8b090747e5876c8e6880798fcb

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.71, NixOS, 27.05 (Axolotl), 27.05.20261226.08188e7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6+1`
 - nixpkgs: `/nix/store/g0d5ssnzkmilzbgshczxfd94vfh7cpza-source`

### Notify maintainers

@NickCao 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/608848
