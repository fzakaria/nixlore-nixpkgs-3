From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cache.nixos.org is down
Date: Thu, 14 Sep 2017 20:00:23 +0000
Message-ID: <29389.c329592509@nixpkgs.nixlore.dev>
In-Reply-To: <29389@nixpkgs.nixlore.dev>
References: <29389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29389#issuecomment-329592509
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cache is in multiple regions.  Europe seems OK to me, though I'm not sure if it will help to try cross-region downloads.  FWIW:
```
$ dig cache.nixos.org +short
d3m36hgdyp4koz.cloudfront.net.
13.32.121.5
13.32.121.15
13.32.121.41
13.32.121.49
13.32.121.89
13.32.121.95
13.32.121.175
13.32.121.233

$ dig cache.nixos.org +short AAAA
d3m36hgdyp4koz.cloudfront.net.
2600:9000:20ac:1e00:10:dfa4:b0c0:93a1
2600:9000:20ac:2800:10:dfa4:b0c0:93a1
2600:9000:20ac:2c00:10:dfa4:b0c0:93a1
2600:9000:20ac:6c00:10:dfa4:b0c0:93a1
2600:9000:20ac:7400:10:dfa4:b0c0:93a1
2600:9000:20ac:ba00:10:dfa4:b0c0:93a1
2600:9000:20ac:ea00:10:dfa4:b0c0:93a1
2600:9000:20ac:fc00:10:dfa4:b0c0:93a1
```
