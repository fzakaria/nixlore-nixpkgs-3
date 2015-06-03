From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ATLAS on OSX
Date: Wed, 03 Jun 2015 11:08:43 +0000
Message-ID: <8146.c108300108@nixpkgs.nixlore.dev>
In-Reply-To: <8146@nixpkgs.nixlore.dev>
References: <8146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8146#issuecomment-108300108
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My issue was http://sourceforge.net/p/math-atlas/support-requests/856/ and was fixed with

```
postConfigure = ''                                                            
    sed -i.bak "s/SMAFLAGS =\s*$/SMAFLAGS = -O0/" tune/sysinfo/Make.inc         
    sed -i.bak "s/DMAFLAGS =\s*$/DMAFLAGS = -O0/" tune/sysinfo/Make.inc
```

I now remember that my previous successful were on a different mac (different cpu), so this is probably Core2Duo specific issue.
