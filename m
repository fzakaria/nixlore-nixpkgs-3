From: "aaronlevin" <aaronlevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: File System / SSD Failures on Lenovo X250 (not kernel, not hardware)
Date: Fri, 11 Dec 2015 16:56:54 +0000
Message-ID: <11276.c163989716@nixpkgs.nixlore.dev>
In-Reply-To: <11276@nixpkgs.nixlore.dev>
References: <11276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11276#issuecomment-163989716
X-GitHub-Login: aaronlevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mbakke is it possible that having `allowDiscards` in `luks` was overriding my `libata.force=noncq`/`libata.force=noncqtrim` settings? I'm jinxing myself by saying this, but my system has been stable for 1.5 days since (potentially not all correlated):
- setting `libata.force=noncq`
- setting `libata.force=noncqtrim`
- force loading `libata` module to load in `initrd`
- removing `allowDiscards` from my `luks` configuration
