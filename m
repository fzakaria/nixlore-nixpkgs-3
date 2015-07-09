From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Too slow downloads from cache
Date: Thu, 09 Jul 2015 10:53:43 +0000
Message-ID: <8502.c119908003@nixpkgs.nixlore.dev>
In-Reply-To: <8502@nixpkgs.nixlore.dev>
References: <8502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8502#issuecomment-119908003
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our office and @cpages home have a similar set of IPs returned by the DNS, for cache.nixos.org. My home, where all is not that fast but more stable, has a different set.

The annoying set that most of the time gets stuck, but sometimes works at 7MB/s are:

```
cache.nixos.org.        719     IN      CNAME   d3m36hgdyp4koz.cloudfront.net.
d3m36hgdyp4koz.cloudfront.net. 60 IN    A       54.230.60.227
d3m36hgdyp4koz.cloudfront.net. 60 IN    A       54.192.60.50
d3m36hgdyp4koz.cloudfront.net. 60 IN    A       54.230.61.177
d3m36hgdyp4koz.cloudfront.net. 60 IN    A       54.230.60.122
d3m36hgdyp4koz.cloudfront.net. 60 IN    A       54.192.61.247
d3m36hgdyp4koz.cloudfront.net. 60 IN    A       54.230.62.218
d3m36hgdyp4koz.cloudfront.net. 60 IN    A       54.230.61.109
d3m36hgdyp4koz.cloudfront.net. 60 IN    A       54.230.63.229
```

The set that work at ~1MB/s but reliable are:

```
cache.nixos.org.        2450    IN      CNAME   d3m36hgdyp4koz.cloudfront.net.
d3m36hgdyp4koz.cloudfront.net. 60 IN    A       54.192.219.6
d3m36hgdyp4koz.cloudfront.net. 60 IN    A       54.192.219.242
d3m36hgdyp4koz.cloudfront.net. 60 IN    A       54.230.219.35
d3m36hgdyp4koz.cloudfront.net. 60 IN    A       54.230.219.73
d3m36hgdyp4koz.cloudfront.net. 60 IN    A       54.230.219.11
d3m36hgdyp4koz.cloudfront.net. 60 IN    A       54.230.219.42
d3m36hgdyp4koz.cloudfront.net. 60 IN    A       54.230.219.17
d3m36hgdyp4koz.cloudfront.net. 60 IN    A       54.230.218.247
```
