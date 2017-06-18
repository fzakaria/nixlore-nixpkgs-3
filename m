From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zram-reloader.service broken by security.lockKernelModules
Date: Sun, 18 Jun 2017 07:07:40 +0000
Message-ID: <26686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26686
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that I'm using the hardened profile, which enables
`security.lockKernelModules`, whenever I run `nixos-rebuild switch`,
I'm told that the systemd unit `zram-reloader.service` failed with the
error "Operation not permitted" while trying to unload the `zram`
kernel module.

I'm not saying this is a bug — it seems to be the `lockKernelModules`
feature working as intended — but it's a bit annoying and I wonder
whether something could be done about it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26686
