From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_selenium:_2.44_to_2.52_(2.53_tested_but_not_working?= =?utf-8?q?_well;_2.44_fails_=E2=80=A6?=
Date: Sat, 04 Jun 2016 20:39:43 +0000
Message-ID: <15982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15982
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
## 2.44

2.44 no longer works as the firefox extension won't work with 46.0.1 onwards as it is not signed. this has been fixed in later releases of selenium.
- https://github.com/seleniumhq/selenium-google-code-issue-archive/issues/8399
- https://wiki.mozilla.org/Add-ons/Extension_Signing
## 2.52

**the latest working release seems to be 2.52**
## 2.53

2.53 does not work either:
```
[nix-shell:~/Desktop/projects/nlnet/nlnet]$ python3 selenium_test.py 
Traceback (most recent call last):
  File "selenium_test.py", line 8, in <module>
    driver = webdriver.Firefox()
  File "/nix/store/2w9rzalqavjfc9md287fyj3kplghgcxd-python3.5-selenium-2.53.0/lib/python3.5/site-packages/selenium/webdriver/firefox/webdriver.py", line 62, in __init__
    firefox_options.binary_location = self.binary if isinstance(self.binary, basestring) else self.binary._get_firefox_start_cmd()
NameError: name 'basestring' is not defined

```
this is a known bug and being fixed in 2.53.1 which, at the time of writing, was not release yet.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15982
base-commit: 01da474aa1307c9e4c068d7eb96023beaf3431c3
