From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve organization of PHP ecosystem
Date: Wed, 12 Jul 2017 05:54:26 +0000
Message-ID: <24432.c314659293@nixpkgs.nixlore.dev>
In-Reply-To: <24432@nixpkgs.nixlore.dev>
References: <24432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24432#issuecomment-314659293
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note here is another way to build a php environment with the needed extensions: http://stesie.github.io/2016/08/nixos-php-and-phpstorm

These patterns should be able to be adapted into a build env function/override. Kind of like:

```
php.buildEnv.override {
  extensions = with phpPackages; [
    redis
    xdebug
  ]
}
```

To avoid needing to recompile everything each time, should this all be done with shared object? I'm not entirely sure between what extensions can/must be statically compiled and what can/must be dynamically linked.
