From: "bflyblue" <bflyblue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: datadog 5: fails to parse newer iostat output
Date: Mon, 07 May 2018 10:22:59 +0000
Message-ID: <40103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40103
X-GitHub-Login: bflyblue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
May 07 12:04:45 toolkit1 dd-agent[1791]: 2018-05-07 12:04:45,443 | ERROR | dd.collector | checks.collector(unix.py:220) | Cannot extract IO statistics
May 07 12:04:45 toolkit1 dd-agent[1791]: Traceback (most recent call last):
May 07 12:04:45 toolkit1 dd-agent[1791]:   File "/nix/store/raw9gp68al3nj6gg5mcqk32s8lm8ws2m-dd-agent-5.11.2/agent/checks/system/unix.py", line 139, in check
May 07 12:04:45 toolkit1 dd-agent[1791]:     io.update(self._parse_linux2(stdout))
May 07 12:04:45 toolkit1 dd-agent[1791]:   File "/nix/store/raw9gp68al3nj6gg5mcqk32s8lm8ws2m-dd-agent-5.11.2/agent/checks/system/unix.py", line 42, in _parse_linux2
May 07 12:04:45 toolkit1 dd-agent[1791]:     recentStats = output.split('Device:')[2].split('\n')
May 07 12:04:45 toolkit1 dd-agent[1791]: IndexError: list index out of range
May 07 12:04:45 toolkit1 dd.collector[1791]: ERROR (unix.py:220): Cannot extract IO statistics
                                             Traceback (most recent call last):
                                               File "/nix/store/raw9gp68al3nj6gg5mcqk32s8lm8ws2m-dd-agent-5.11.2/agent/checks/system/unix.py", line 139, in check
                                                 io.update(self._parse_linux2(stdout))
                                               File "/nix/store/raw9gp68al3nj6gg5mcqk32s8lm8ws2m-dd-agent-5.11.2/agent/checks/system/unix.py", line 42, in _parse_linux2
                                                 recentStats = output.split('Device:')[2].split('\n')
                                             IndexError: list index out of range
```

## Technical details

Newer versions of `iostat` have changed their output slightly and no longer include the colon after Device:

```
Device             tps    kB_read/s    kB_wrtn/s    kB_read    kB_wrtn
sda               0.92         0.51         9.95    1964789   38467824
```

Can confirm adding the following line to the `dd-agent` buildCommand does work around this issue:

```
sed -i 's/Device:/Device/' $out/agent/checks/system/unix.py
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40103
