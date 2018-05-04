From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minitube: 2.4 -> 2.9
Date: Fri, 04 May 2018 19:51:39 +0000
Message-ID: <39977.c386714377@nixpkgs.nixlore.dev>
In-Reply-To: <39977@nixpkgs.nixlore.dev>
References: <39977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39977#issuecomment-386714377
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji did you encounter *any* issues while using this package? I tried playing around with it a bit and besides the probably unrelated `vdpau_avcodec generic error: Xlib is required for VDPAU` error no errors arise and the application works fine.

Interestingly enough the qt4 variant (v2.4) broke for me with the following errors:

```
[0000000002a8b6b8] core input error: Your input can't be opened
[0000000002a8b6b8] core input error: VLC is unable to open the MRL 'https://r2---sn-4g5e6nsk.googlevideo.com/videoplayback?ipbits=0&fexp=23724337&dur=213.623&mime=video%2Fmp4&itag=18&source=youtube&mm=31%2C26&mn=sn-4g5e6nsk%2Csn-25ge7nsl&requiressl=yes&ip=2a00%3Acb0%3A8002%3A1055%3Aca5b%3A76ff%3Afeca%3Ad3c5&gir=yes&ratebypass=yes&fvip=6&mt=1525462356&mv=u&pl=34&id=o-AB_szYNuSyeBAYSWlJmrYpJWbFI7_d6C6zX-mV9oIn1G&ei=xLfsWvbaLNDbgQf03bqQDA&ms=au%2Conr&c=WEB&key=yt6&lmt=1524755502570017&clen=19154330&expire=1525484580&sparams=clen%2Cdur%2Cei%2Cgir%2Cid%2Cip%2Cipbits%2Citag%2Clmt%2Cmime%2Cmm%2Cmn%2Cms%2Cmv%2Cpl%2Cratebypass%2Crequiressl%2Csource%2Cexpire&signature=undefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefinedundefined'. Check the log for details.
Phonon error: "No active input"  Phonon::NormalError  
```

I'm unfortunately unable to estimate how serious the error is you described, so I'm unsure if we should merge for now or try further investigation (in case the application is unusable for you) :-)
