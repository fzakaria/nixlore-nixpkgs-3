From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: 7.1.22 -> 7.1.23, 7.2.10 -> 7.2.11
Date: Thu, 11 Oct 2018 20:33:39 +0000
Message-ID: <48228.c429108515@nixpkgs.nixlore.dev>
In-Reply-To: <48228@nixpkgs.nixlore.dev>
References: <48228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48228#issuecomment-429108515
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48228&attempt_id=94e95849-958b-4b83-8952-90bc4cf3021f)

Attempted: php71, php72

Partial log (click to expand)
```
/private/tmp/nix-build-php-7.2.11.drv-0/php-7.2.11/main/php_config.h:2622:24: note: expanded from macro 'zend_finite'
#define zend_finite(a) finite(a)
                       ^
/nix/store/9qg328ylika82gn18yxy3a0j0chb9nxa-libc++-5.0.2/include/c++/v1/math.h:439:1: note: 'isfinite' declared here
isfinite(_A1 __lcpp_x) _NOEXCEPT
^
2 errors generated.
make: *** [Makefile:1177: ext/intl/intl_convertcpp.lo] Error 1
builder for '/nix/store/08ckj13dxbjly3imy6rnrcb5ba7gkmqn-php-7.2.11.drv' failed with exit code 2
error: build of '/nix/store/08ckj13dxbjly3imy6rnrcb5ba7gkmqn-php-7.2.11.drv', '/nix/store/71mhcb9bs4icmm1ihiby4ap1va1y9nzf-php-7.1.23.drv' failed
```
