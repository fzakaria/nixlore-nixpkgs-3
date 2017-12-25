From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to override some arguments in qemu package.
Date: Mon, 25 Dec 2017 20:54:19 +0000
Message-ID: <33056.c353890325@nixpkgs.nixlore.dev>
In-Reply-To: <33056@nixpkgs.nixlore.dev>
References: <33056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33056#issuecomment-353890325
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Better use `nixpkgs.overlays`:

```
{
  nixpkgs.overlays = [(final: previous: {
    qemu_kvm = previous.qemu_kvm.override {
      sdlSupport = false;
      pulseSupport = false;
      vncSupport = false;
      spiceSupport = false;
      xenSupport = false;
      usbredirSupport = false;
    };
  })];

  virtualisation.libvirtd = {
    enable = true;
    enableKVM = true;
  };
}
```
