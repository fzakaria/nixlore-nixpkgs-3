From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.15.1 -> 1.16.0
Date: Fri, 08 Sep 2017 17:38:54 +0000
Message-ID: <29127.c328168116@nixpkgs.nixlore.dev>
In-Reply-To: <29127@nixpkgs.nixlore.dev>
References: <29127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29127#issuecomment-328168116
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After applying this update, vscode no longer creates a graphical window.
The background process exists though:

```
$ code
$ ps aux | grep code
joerg    20852  8.2  0.7 1260488 58880 ?       Ssl  18:36   0:00 /nix/store/bc4ypzd896pi73by7cfjbmwa2kpv7gai-vscode-1.16.0/lib/vscode/code --skip-getting-started
joerg    20868  1.7  0.2 477248 20708 ?        S    18:36   0:00 /nix/store/bc4ypzd896pi73by7cfjbmwa2kpv7gai-vscode-1.16.0/lib/vscode/code --type=zygote --no-sandbox
joerg    20896  2.5  0.3 510552 26816 ?        Sl   18:36   0:00 /nix/store/bc4ypzd896pi73by7cfjbmwa2kpv7gai-vscode-1.16.0/lib/vscode/code --type=gpu-process --no-sandbox --supports-dual-gpus=false --gpu-driver-bug-workarounds=7,23,74 --disable-gl-extensions=GL_KHR_blend_equation_advanced GL_KHR_blend_equation_advanced_coherent --gpu-vendor-id=0x0000 --gpu-device-id=0x0000 --gpu-driver-vendor --gpu-driver-version --gpu-driver-date --service-request-channel-token=AB42B1
joerg    20998  0.0  0.0 119832  1436 pts/5    S+   18:36   0:00 grep --binary-files=without-match --directories=skip --color=auto code
```
