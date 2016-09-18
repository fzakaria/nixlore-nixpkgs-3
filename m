From: "srp" <srp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rngd: update modalias to match cpu type
Date: Sun, 18 Sep 2016 01:18:21 +0000
Message-ID: <18680.c247817872@nixpkgs.nixlore.dev>
In-Reply-To: <18680@nixpkgs.nixlore.dev>
References: <18680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18680#issuecomment-247817872
X-GitHub-Login: srp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know a lot about udev, but looks like modalias needs to match against _/sys/devices/system/cpu/modalias_? This is what it looks like on my current ec2 box:

```
# cat /sys/devices/system/cpu/modalias
cpu:type:x86,ven0000fam0006mod003F:feature:,0000,0001,0002,0003,0004,0005,0006,0007,0008,0009,000B,000C,000D,000E,000F,0010,0011,0013,0017,0018,0019,001A,001C,002B,0034,003B,003D,0068,006F,0070,0072,0074,0075,0076,007D,0080,0081,0089,008C,008D,0091,0093,0094,0095,0096,0097,0098,0099,009A,009B,009C,009D,009E,009F,00C0,00C5,0120,0123,0125,0127,0128,0129,012A,0140
```

Looks like the formatting changed? Should I update this pull request to change the mod alias to something more like `"cpu:type:x86,*feature:*009E*"`? That seems to work for me.
