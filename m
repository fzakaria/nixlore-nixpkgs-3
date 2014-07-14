From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent tests failure due to X server not starting
Date: Mon, 14 Jul 2014 06:36:46 +0000
Message-ID: <3214.c48869450@nixpkgs.nixlore.dev>
In-Reply-To: <3214@nixpkgs.nixlore.dev>
References: <3214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3214#issuecomment-48869450
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked changelog between 3.12 and 3.14; [this](http://kernelnewbies.org/Linux_3.13#head-95b9d90d041dae54e0cdbb09b66078ba6a856daf) seemed likely. From [the commit message](http://git.kernel.org/cgit/linux/kernel/git/torvalds/linux.git/commit/?id=7ad9684721606efbfb9b347346816e1e6baff8bb):

```
 Another effect is that the xorg vesa driver will not attach to the device and thus the Xorg server will automatically use the fbdev driver instead.
```

It seems the VM is hard-coded to use vesa at 1024x768 resolution; I commented those lines out and now the VM boots. I'm not certain which driver it actually ends up using.
