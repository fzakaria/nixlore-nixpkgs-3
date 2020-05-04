From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Mon, 04 May 2020 19:12:31 +0000
Message-ID: <82920.c623651343@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-623651343
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was also trying to improve the test and it should in theory be possible to test this end-to-end, i.e. including the javascript that runs in browser by means of the `enableOCR` test option, [v4l2loopback](https://github.com/umlaeute/v4l2loopback) kernel module and [xdo tool](https://github.com/jordansissel/xdotool).

The module must be enabled in node configuration:
```
boot.extraModulePackages = with config.boot.kernelPackages; [ v4l2loopback ];
```
Then it's possible to create mock camera that will output static image with text:
```
modprobe v4l2loopback
convert -border 250 -font DejaVu-Serif -pointsize 50 -extent 640x480 label:'Hello Client1' /tmp/image.png
ffmpeg -loop 1 -re -i /tmp/image.png -f v4l2 -vcodec rawvideo -pix_fmt yuv420p /dev/video0
```
This is where I got stuck:
* I can't figure out how to import CA certificate into Firefox from the command line (without excessive yak-shaving). This is needed because camera can only be used in secure context i.e. over https.
* Chromium doesn't detect the mock camera.

Any ideas?
