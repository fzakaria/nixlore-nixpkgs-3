From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: only enable the service if needed
Date: Wed, 28 Sep 2016 15:22:22 +0000
Message-ID: <19038.c250200300@nixpkgs.nixlore.dev>
In-Reply-To: <19038@nixpkgs.nixlore.dev>
References: <19038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19038#issuecomment-250200300
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@groxxda, this is nitpicking admittedly, but this is slightly shorter:

``` shell
${pkgs.gzip}/bin/zgrep --quiet "CONFIG_AUDIT=n" /proc/config.gz && exit 0
```
