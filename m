From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-env -iA ... with remote builder builds successfully but fails to install
Date: Thu, 15 Nov 2018 05:36:35 +0000
Message-ID: <50387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50387
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have no idea what's going on. I'm sure it's user error but have no idea what I'm doing wrong or how to fix it. I just want to install a package, having it built remotely if necessary.

### Steps to reproduce

```
$ NIX_REMOTE=ssh-ng://root@1.2.3.4 nix-env -f /etc/nixpkgs-chromium-wayland -iA chromiumDev

...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vj4avmkpvxzbv7b8pb1wsazn4yim4yc7-chromium-72.0.3590.0-sandbox/bin
patching script interpreter paths in /nix/store/vj4avmkpvxzbv7b8pb1wsazn4yim4yc7-chromium-72.0.3590.0-sandbox
checking for references to /tmp/nix-build-chromium-72.0.3590.0.drv-0 in /nix/store/vj4avmkpvxzbv7b8pb1wsazn4yim4yc7-chromium-72.0.3590.0-sandbox...
building '/nix/store/l1sd1w04m0k68xrnls1naw16lqi6dpm9-chromium-dev-72.0.3590.0.drv'...
'/nix/store/l9sjwn16lc0qxajqz53ds4dsmhdrhn3w-chromium-dev-72.0.3590.0-sandbox' -> '/nix/store/vj4avmkpvxzbv7b8pb1wsazn4yim4yc7-chromium-72.0.3590.0-sandbox'
'/nix/store/ds7i0s0y665m1hmzmd8mlci2hp9hc73j-chromium-browser.desktop/share/applications/chromium-browser.desktop' -> '/nix/store/xvmaz8nh4xsa27xkzpgbyq3arp57g181-chromium-dev-72.0.3590.0/share/applications/chromium-browser.desktop'
building '/nix/store/n9zkh6d5a0pppjldy8f2z9y3dpzxh9vi-user-environment.drv'...
error: unsupported builtin function 'buildenv'
builder for '/nix/store/n9zkh6d5a0pppjldy8f2z9y3dpzxh9vi-user-environment.drv' failed with exit code 1
error: build of '/nix/store/n9zkh6d5a0pppjldy8f2z9y3dpzxh9vi-user-environment.drv' failed

```

I'm honestly not sure what it's talking about. Previously when I ran it, it was whining about `cloudflare-cli` which I'd previously installed with `nix-env`. I removed it and it proceeded, to just get stuck here. I really don't understand why it's causing me problems.

**NOTE**: if I do `nix-env -f /etc/nixpkgs-chromium-wayland -iA hello` it works fine, which makes me think maybe the remote build is triggering some other incorrect path other than "just make this pkg available in the environment"?

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50387
