From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tlp-sleep.service fails to run
Date: Tue, 26 May 2020 18:14:09 +0000
Message-ID: <88958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88958
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
tlp-sleep.service fails to run which prevents the TLP policy to be applied after suspend/resume

**To Reproduce**
1. Enable TLP
2. Suspend & resume

**Expected behavior**
New TLP policy is applied

**Additional context**
```
$ systemctl status tlp-sleep.service
● tlp-sleep.service - TLP suspend/resume
   Loaded: loaded (/nix/store/22c20bdsk1ffb493qpmksgc7l4iwpx70-unit-tlp-sleep.service/tlp-sleep.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Tue 2020-05-26 10:34:58 PDT; 23min ago
  Process: 9966 ExecStart=/nix/store/cygjxl81404dih4ngpxqpxsy8n4f3nab-tlp-1.2.2/bin/tlp suspend (code=exited, status=1/FAILURE)
 Main PID: 9966 (code=exited, status=1/FAILURE)
       IP: 0B in, 0B out
      CPU: 39ms

May 26 10:34:58 babylon5 systemd[1]: Starting TLP suspend/resume...
May 26 10:34:58 babylon5 systemd[1]: tlp-sleep.service: Main process exited, code=exited, status=1/FAILURE
May 26 10:34:58 babylon5 systemd[1]: tlp-sleep.service: Failed with result 'exit-code'.
May 26 10:34:58 babylon5 systemd[1]: Failed to start TLP suspend/resume.
```

`TLP_DEBUG` doesn't work unfortunately:
```
logger: unknown facility name: debug
logger: unknown facility name: debug
logger: unknown facility name: debug
logger: unknown facility name: debug
logger: unknown facility name: debug
logger: unknown facility name: debug
logger: unknown facility name: debug
logger: unknown facility name: debug
```

**Notify maintainers**
@abbradar 

**Metadata**
```
hese paths will be fetched (0.06 MiB download, 0.31 MiB unpacked):
  /nix/store/b4kbdvdyb80r57jhx7665117k75v4jrl-stdenv-linux
  /nix/store/hzrq5ccamfkwdkl9gqqsh3ryprzvs044-bash-interactive-4.4-p23-dev
copying path '/nix/store/hzrq5ccamfkwdkl9gqqsh3ryprzvs044-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/b4kbdvdyb80r57jhx7665117k75v4jrl-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.42, NixOS, 20.03.1950.48723f48ab9 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1950.48723f48ab9"`
 - channels(mpiechotka): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88958
