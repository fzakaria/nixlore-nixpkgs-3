From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kexec-tools: use depsBuildBuild to get the right compiler
Date: Sat, 27 Apr 2019 02:35:25 +0000
Message-ID: <60291.c487247752@nixpkgs.nixlore.dev>
In-Reply-To: <60291@nixpkgs.nixlore.dev>
References: <60291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60291#issuecomment-487247752
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replicated with `nix build nixpkgs.pkgsi686Linux.alsaPlugins`, originating from `hardware.pulseaudio.support32Bit`.

```
➜ nix build nixpkgs.pkgsi686Linux.alsaPlugins
builder for '/nix/store/cps7hzshg0kbyy9j8xdg11xhcfxh634s-libjack2-1.9.12.drv' failed with exit code 1; last 1 log lines:
  while setting up the build environment: executing '/nix/store/cl92j2hbhyfs3l9cpr8lxycnpcrp17yp-bash-4.4-p23/bin/bash': Exec format error
cannot build derivation '/nix/store/8hk05iscvpp1ss5ll7zqxjj8qlxlznq7-alsa-plugins-1.1.8.drv': 1 dependencies couldn't be built
[0 built (1 failed)]
error: build of '/nix/store/8hk05iscvpp1ss5ll7zqxjj8qlxlznq7-alsa-plugins-1.1.8.drv' failed
```
