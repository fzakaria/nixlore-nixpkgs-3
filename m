From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Confusing prompt when sourcing env-vars
Date: Thu, 21 Jun 2018 16:00:38 +0000
Message-ID: <42331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42331
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm confused by this (on 18.03):

```
note: keeping build directory '/tmp/nix-build-chromium-67.0.3396.87.drv-0'
builder for '/nix/store/lm75yx635ad87s85x7jb69ara9cpvhqx-chromium-67.0.3396.87.drv' failed with exit code 2
cannot build derivation '/nix/store/wn3izifdhp6725cx64pjhg06mx1gqc1l-chromium-osmesa.drv': 1 dependencies couldn't be built
error: build of '/nix/store/wn3izifdhp6725cx64pjhg06mx1gqc1l-chromium-osmesa.drv' failed

[root@builder:~]# cd /tmp/nix-build-chromium-67.0.3396.87.drv-0

[root@builder:/tmp/nix-build-chromium-67.0.3396.87.drv-0]# ls
chromium-67.0.3396.87  env-vars

[root@builder:/tmp/nix-build-chromium-67.0.3396.87.drv-0]# source env-vars 

[root@builder:/tmp/nix-build-chromium-67.0.3396.87.drv-0/chromium-67.0.3396.87]# ls
chromium-67.0.3396.87  env-vars

[root@builder:/tmp/nix-build-chromium-67.0.3396.87.drv-0/chromium-67.0.3396.87]# cd chromium-67.0.3396.87/

[root@builder:/tmp/nix-build-chromium-67.0.3396.87.drv-0/chromium-67.0.3396.87]# ls
android_webview  build_overrides  cloud_print          DEPS                google_update  LICENSE.chromium_os  out                      printing   storage      WATCHLISTS
apps             buildtools       CODE_OF_CONDUCT.md   device              gpu            mash                 out_bootstrap            README.md  styleguide   webrunner
ash              cc               codereview.settings  docs                headless       media                OWNERS                   remoting   testing
AUTHORS          chrome           components           ENG_REVIEW_OWNERS   infra          mojo                 pdf                      rlz        third_party
base             chromecast       content              extensions          ios            native_client        ppapi                    sandbox    tools
blink            chrome_cleaner   courgette            gin                 ipc            native_client_sdk    PRESUBMIT.py             services   ui
build            chrome_elf       crypto               gn-gen-outputs.txt  jingle         net                  PRESUBMIT_test_mocks.py  skia       url
BUILD.gn         chromeos         dbus                 google_apis         LICENSE        notification_helper  PRESUBMIT_test.py        sql        v8
```

Why after `source env-vars` is the directory in the shell prompt changed, but the apparent location isn't? And after the `cd`, the apparent location changes but the shell prompt doesnt?

Is this expected, or a bug?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42331
