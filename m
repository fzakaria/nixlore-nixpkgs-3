From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use zstd for ISO and SD images
Date: Fri, 24 Apr 2020 16:40:52 +0000
Message-ID: <85947.c619121699@nixpkgs.nixlore.dev>
In-Reply-To: <85947@nixpkgs.nixlore.dev>
References: <85947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85947#issuecomment-619121699
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I compressed a 2.7 GB aarch64 NixOS image with the following results:

`bzip2`
* output size: 627353716 bytes
* duration: 217 seconds

```
real	3m36.963s
user	3m35.370s
sys	0m1.552s
```

`zstd -T4`:
* output size: 614908377 (2% decrease)
* duration: 10 seconds (95% faster) :exploding_head: 

```
real	0m10.069s
user	0m36.025s
sys	0m1.431s
```

It seems that zstd is even in the Debian stable, so this change is worth considering.
