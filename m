From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Tue, 25 Aug 2020 14:21:02 +0000
Message-ID: <79370.c680055430@nixpkgs.nixlore.dev>
In-Reply-To: <79370@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#issuecomment-680055430
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar `qemu-user` / `binfmt` is not necessarily needed (and people report hangs of the VMs when building certain packages)

You can try cross-compiling the image instead, using something like https://gist.github.com/sorki/548de08f621b066c94f0c36a7a78cc41 - unless you need graphics it's a viable way to build images, provided you pick working commit (master is almost working for me except for failing `texinfo` build due to `smartmontools` -> `mailutils` -> `texinfo` dep chain, where `smartmontools` is pulled from `nixos/modules/profiles/base.nix` which can be patched directly in checkout or overridden somehow properly I guess.

Regarding parameters I'm not quite sure how these are implemented but I've tried to decompile the one you've posted (https://github.com/raspberrypi/firmware/blob/master/boot/overlays/allo-piano-dac-plus-pcm512x-audio.dtbo) with `dtc -I dtb -O dts < allo-piano-dac-plus-pcm512x-audio.dtbo` and there's basically this part
```
__overrides__ {
	24db_digital_gain = <0x00>;
	glb_mclk = <0x00>;
}
```
which could be templated using Nix if you provide the overlay as Nix string.
