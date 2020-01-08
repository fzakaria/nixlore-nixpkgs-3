From: "magthe" <magthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromedriver can't start chromium due to mode
Date: Wed, 08 Jan 2020 21:21:50 +0000
Message-ID: <77338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77338
X-GitHub-Login: magthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Description of the bug**

The mode on the file `/nix/store/0xw5s9xbcx50qyvygwdy37clanag9cis-chromium-78.0.3904.108-sandbox/bin/__chromium-suid-sandbox` doesn't allow it to be used.

**To Reproduce**
Steps to reproduce the behavior:
1. Start `chromedriver`
2. Start a session

At that point I see the following printed:

```
[1578516609.828][INFO]: Launching chrome: /bin/chromium --disable-background-networking --disable-client-side-phishing-detection --disable-default-apps --disable-hang-monitor --disable-popup-blocking --disable-prompt-on-repost --disable-sync --enable-automation --enable-blink-features=ShadowDOMV0 --enable-logging --force-fieldtrials --ignore-certificate-errors --load-extension=/tmp/.com.google.Chrome.AcfRhU/internal --log-level=0 --no-first-run --password-store=basic --remote-debugging-port=0 --test-type=webdriver --use-mock-keychain --user-data-dir=/tmp/.com.google.Chrome.beiV80 data:,
[32:32:0108/205009.916566:FATAL:setuid_sandbox_host.cc(157)] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I'm aborting now. You need to make sure that /nix/store/0xw5s9xbcx50qyvygwdy37clanag9cis-chromium-78.0.3904.108-sandbox/bin/__chromium-suid-sandbox is owned by root and has mode 4755.
```

And indeed the mode of that file isn't 4755:

```
bash-4.4$ stat __chromium-suid-sandbox
  File: __chromium-suid-sandbox
  Size: 354472          Blocks: 696        IO Block: 4096   regular file
Device: 3bh/59d Inode: 26218064    Links: 1
Access: (0555/-r-xr-xr-x)  Uid: (    0/ UNKNOWN)   Gid: (    0/ UNKNOWN)
Access: 1970-01-01 00:00:01.000000000 +0000
Modify: 1970-01-01 00:00:01.000000000 +0000
Change: 2020-01-08 21:10:01.019984241 +0000
 Birth: -
```

**Expected behavior**

I expect `chromedriver` to be able to start browser sessions.

**Metadata**

```
21:41 ❯ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/pxkadc3cnbpwjqgas3pjryp4nwj4nhjw-nix-info
copying path '/nix/store/pxkadc3cnbpwjqgas3pjryp4nwj4nhjw-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.8-arch1-1, Arch Linux, noversion`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(magnus): `"nixpkgs-20.03pre204216.cc6cf0a96a6"`
 - nixpkgs: `/home/magnus/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77338
