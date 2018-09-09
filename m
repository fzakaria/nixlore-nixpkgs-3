From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openbsm build is slightly impure
Date: Sun, 09 Sep 2018 15:24:54 +0000
Message-ID: <46429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46429
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in the midst of replacing old CF with new CF and am building a bunch of stuff. I was building Go, which depends indirectly on openbsm, and noticed it failing for seemingly unrelated reason to CF. I eventually compared my `./configure` run with a good one on Hydra and found a lone meaningful diff:

The successful one, at the very end of its configure run, says:

```
checking for /usr/include/mach/audit_triggers.defs... no
```

whereas my broken build said:

```
checking for /usr/include/mach/audit_triggers.defs... yes
```

The build then proceeded to do this and die:

```
Making all in audit
make[2]: Entering directory '/private/tmp/nix-build-openbsm-1.1.drv-1/source/bin/audit'
user auditd_controlUser.c -header auditd_control.h -server /dev/null -sheader /dev/null ../../bin/auditd/auditd_control.defs
/nix/store/vbci0jg8xaa6rphg412vmf3xmzw42114-bash-4.4-p23/bin/bash: user: command not found
make[2]: [Makefile:527: auditd_controlUser.c] Error 127 (ignored)
clang -DHAVE_CONFIG_H -I. -I../../config -I../.. -I../.. -I../../sys    -g -O2 -c auditd_controlUser.c
clang-5.0: error: no such file or directory: 'auditd_controlUser.c'
clang-5.0: error: no input files
make[2]: *** [Makefile:275: auditd_controlUser.o] Error 1
```

If you look at the source, it seems to be expecting mig. I'll probably fix it later but just wanted to record it so I don't forget.

cc @matthewbauer @LnL7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46429
