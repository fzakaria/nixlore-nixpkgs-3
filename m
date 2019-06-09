From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bcc: 0.9.0 -> 0.10.0
Date: Sun, 09 Jun 2019 21:33:27 +0000
Message-ID: <62912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62912
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This upgrade makes bcc execsnoop work on the latest 4.19 kernel.

bcc execsnoop 0.9.0 + Linux 4.19.48: instant kernel panic + reboot; don't test this in production (#62865)

bcc execsnoop 0.9.0 + Linux 4.19.49:
```
# execsnoop                                                     

PCOMM            PID    PPID   RET ARGS
Traceback (most recent call last):
  File "_ctypes/callbacks.c", line 232, in 'calling callback function'
  File "/nix/store/zisijlanfkrw95dkbwcfb2hgi34fkqf5-bcc-0.9.0/lib/python3.7/site-packages/bcc/table.py", line 676, in raw_cb_
    callback(cpu, data, size)
  File "/nix/store/zisijlanfkrw95dkbwcfb2hgi34fkqf5-bcc-0.9.0/share/bcc/tools/.execsnoop-wrapped", line 199, in print_event
    event = b["events"].event(data)
  File "/nix/store/zisijlanfkrw95dkbwcfb2hgi34fkqf5-bcc-0.9.0/lib/python3.7/site-packages/bcc/table.py", line 654, in event
    self._event_class = self._get_event_class()
  File "/nix/store/zisijlanfkrw95dkbwcfb2hgi34fkqf5-bcc-0.9.0/lib/python3.7/site-packages/bcc/table.py", line 625, in _get_event_class
    m = re.match(r"(.*)#(.*)", field)
  File "/nix/store/4w1rxv6wfkv728jzmm6pqq3jsqd4yvi7-python3-3.7.3/lib/python3.7/re.py", line 173, in match
    return _compile(pattern, flags).match(string)
TypeError: cannot use a string pattern on a bytes-like object
```
bcc execsnoop 0.10.0 + Linux 4.19.49:
```
# execsnoop
PCOMM            PID    PPID   RET ARGS
[lots of good output]
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I haven't tested the other binaries.

cc maintainers @ragnard @Mic92 @thoughtpolice

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62912
base-commit: 64c2ffbe75517f105e84d4c2b199e043742c3c40
