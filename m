From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: Refactor so we can upgrade PHP per platform
Date: Sat, 22 Sep 2018 15:57:09 +0000
Message-ID: <47162.c423753731@nixpkgs.nixlore.dev>
In-Reply-To: <47162@nixpkgs.nixlore.dev>
References: <47162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47162#issuecomment-423753731
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47162&attempt_id=18b31a23-b087-427b-b190-699af723c435)

Attempted: php71, php72

Partial log (click to expand)
```
/private/tmp/nix-build-php-7.1.21.drv-0/php-7.1.21/main/php_config.h:2548:24: note: expanded from macro 'zend_finite'
#define zend_finite(a) finite(a)
                       ^
/nix/store/qjmqrzk8nhn5maa093fhl3finczz72lw-libc++-5.0.2/include/c++/v1/math.h:439:1: note: 'isfinite' declared here
isfinite(_A1 __lcpp_x) _NOEXCEPT
^
2 errors generated.
make: *** [Makefile:1171: ext/intl/common/common_enum.lo] Error 1
builder for '/nix/store/w0yfdlaydqk3xka0qzg3145rahp6qlyh-php-7.1.21.drv' failed with exit code 2
error: build of '/nix/store/w0yfdlaydqk3xka0qzg3145rahp6qlyh-php-7.1.21.drv' failed
```
