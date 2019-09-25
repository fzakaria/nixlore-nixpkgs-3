From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel/common-config: enable SCHED_DEBUG
Date: Wed, 25 Sep 2019 00:53:12 +0000
Message-ID: <69378.c534804076@nixpkgs.nixlore.dev>
In-Reply-To: <69378@nixpkgs.nixlore.dev>
References: <69378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69378#issuecomment-534804076
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added links towards arch and debian kernel configs on the wiki https://nixos.wiki/wiki/Linux_kernel, if you have a better link for the debian default config, that would be great !
arch and linux have this by default so I will merge it if no one objects soon. Not sure about the backport though. You can merge configs for oyur kernels via
```
  linux_latest_with_virtio = (prev.linux_latest.override {
    structuredExtraConfig = with structuredConfigs; (prev.lib.mkMerge [
      kvmConfigStructured
    ]);
  });

with 
  kvmConfigStructured = {
    KVM_CLOCK = yes;
    KVM_GUEST = yes;
};
for instance
```
