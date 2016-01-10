From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/56] qutebrowser: make youtube work again
Date: Sun, 10 Jan 2016 14:33:29 +0000
Message-ID: <12295.c170353436@nixpkgs.nixlore.dev>
In-Reply-To: <12295@nixpkgs.nixlore.dev>
References: <12295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12295#issuecomment-170353436
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And it isn't limited to qutebrowser either; the same bug also happens with `gst-launch-1.0`:
`gst-launch-1.0 -v playbin uri='https://r8---sn-bvvbax-8pxs.googlevideo.com/videoplayback?mime=video%2Fmp4&expire=1452445526&source=youtube&itag=18&pl=16&dur=2807.756&initcwndbps=2135000&ipbits=0&fexp=9407187%2C9407535%2C9416126%2C9420452%2C9421665%2C9421982%2C9422596%2C9423662%2C9423715%2C9424091%2C9426340%2C9426406%2C9426759&ratebypass=yes&sver=3&signature=6169771E96DCA7C4C39C7F9D6A37EDCD36049DC3.6CA280F37292BBC633DAFBED77ED02F3891F60AC&upn=qpWgN7CetIo&id=o-AH46yQAJdCwDXCfcX6jprDYvN2PNJvCwsj_1E_PA7gxP&mn=sn-bvvbax-8pxs&sparams=dur%2Cid%2Cinitcwndbps%2Cip%2Cipbits%2Citag%2Clmt%2Cmime%2Cmm%2Cmn%2Cms%2Cmv%2Cpl%2Cratebypass%2Crequiressl%2Csource%2Cupn%2Cexpire&ms=au&mv=m&mt=1452423877&mm=31&ip=84.112.114.160&key=yt6&requiressl=yes&lmt=1415400005735118&cpn=kEVeeh7MR5Wbrnph&ptk=All3Media&oid=RdtVKdmbznqbJP7pYackwQ&pltype=contentugc&c=WEB&cver=html5'`

Plays the video with the old certificates file, but not with the new one.

However, I can't see a difference with gnutls-cli or `openssl s_client`...
