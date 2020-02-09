From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: 0.83.0 -> 0.84.0
Date: Sun, 09 Feb 2020 03:16:34 +0000
Message-ID: <77186.c583800213@nixpkgs.nixlore.dev>
In-Reply-To: <77186@nixpkgs.nixlore.dev>
References: <77186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77186#issuecomment-583800213
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This upgrade broke scribus; from above:

```
  /build/scribus-1.5.5/scribus/plugins/import/pdf/slaoutput.cpp: In member function 'void SlaOutputDev::startDoc(PDFDoc*, XRef*, Catalog*)':
  /build/scribus-1.5.5/scribus/plugins/import/pdf/slaoutput.cpp:1232:16: error: 'class GlobalParams' has no member named 'getEnableFreeType'
   1232 |  globalParams->getEnableFreeType(),
        |                ^~~~~~~~~~~~~~~~~
```

Build failure: https://nix-cache.s3.amazonaws.com/log/9qwl54cvym0dzrdlppr99ssf047sqny4-scribus-1.5.5.drv

Should be fixed by: https://github.com/scribusproject/scribus/commit/3742559924136c2471ab15081c5b600dd5feaeb0

Found by @Kiwi and @worldofpeace
