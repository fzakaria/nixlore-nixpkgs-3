From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Fix CVE-2018-17082 (release-18.09)
Date: Sat, 17 Nov 2018 15:32:44 +0000
Message-ID: <50505.c439625590@nixpkgs.nixlore.dev>
In-Reply-To: <50505@nixpkgs.nixlore.dev>
References: <50505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50505#issuecomment-439625590
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50505&attempt_id=d470f63f-76f0-4909-98df-21471f3e2b2e)

Attempted: php71, php72

Partial log (click to expand)
```
/private/tmp/nix-build-php-7.2.12.drv-0/php-7.2.12/main/php_config.h:2625:24: note: expanded from macro 'zend_finite'
#define zend_finite(a) finite(a)
                       ^
/nix/store/qjmqrzk8nhn5maa093fhl3finczz72lw-libc++-5.0.2/include/c++/v1/math.h:439:1: note: 'isfinite' declared here
isfinite(_A1 __lcpp_x) _NOEXCEPT
^
2 errors generated.
make: *** [Makefile:1167: ext/intl/intl_convertcpp.lo] Error 1
builder for '/nix/store/s5k5l4c4m4fbzhvma5n65m851406w719-php-7.2.12.drv' failed with exit code 2
error: build of '/nix/store/afj6qpnpazyzw78z1vib9fl7dczx4hik-php-7.1.24.drv', '/nix/store/s5k5l4c4m4fbzhvma5n65m851406w719-php-7.2.12.drv' failed
```
