From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php71: 7.1.21 -> 7.1.22
Date: Sat, 15 Sep 2018 14:11:54 +0000
Message-ID: <46697.c421576485@nixpkgs.nixlore.dev>
In-Reply-To: <46697@nixpkgs.nixlore.dev>
References: <46697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46697#issuecomment-421576485
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46697&attempt_id=a2a5bb37-76bb-4f8a-97b9-92088519c106)

Attempted: php71

Partial log (click to expand)
```
/private/tmp/nix-build-php-7.1.22.drv-0/php-7.1.22/main/php_config.h:2548:24: note: expanded from macro 'zend_finite'
#define zend_finite(a) finite(a)
                       ^
/nix/store/qjmqrzk8nhn5maa093fhl3finczz72lw-libc++-5.0.2/include/c++/v1/math.h:439:1: note: 'isfinite' declared here
isfinite(_A1 __lcpp_x) _NOEXCEPT
^
2 errors generated.
make: *** [Makefile:1169: ext/intl/intl_convertcpp.lo] Error 1
builder for '/nix/store/2ivf41f98jsvkmqscdwz94rpji8kqgwl-php-7.1.22.drv' failed with exit code 2
error: build of '/nix/store/2ivf41f98jsvkmqscdwz94rpji8kqgwl-php-7.1.22.drv' failed
```
