From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python35, python36: fix reading large files on darwin
Date: Fri, 27 Apr 2018 21:48:32 +0000
Message-ID: <39627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39627
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

python3 can't read(and write?) big files on darwin:
```
# dd if=/dev/zero of=/tmp/test bs=1048576 count=1024 && python3 -c "open('/tmp/test', 'rb').read()"
1024+0 records in
1024+0 records out
1073741824 bytes (1.1 GB, 1.0 GiB) copied, 1.00833 s, 1.1 GB/s

# dd if=/dev/zero of=/tmp/test bs=1048576 count=2048 && python3 -c "open('/tmp/test', 'rb').read()"
2048+0 records in
2048+0 records out
2147483648 bytes (2.1 GB, 2.0 GiB) copied, 2.03879 s, 1.1 GB/s
Traceback (most recent call last):
  File "<string>", line 1, in <module>
OSError: [Errno 22] Invalid argument
```
The bug reproduces on High Sierra and Yosemite. This is also known as macos fread bug # 6434977.

The upstream PR https://github.com/python/cpython/pull/1705 is stalled on fixing tests for Travis. There is no patch for python 3.4, so I don't provide one.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39627
base-commit: ce929e6a92ea9f32bf618d9f73acec2d4fe4dccf
