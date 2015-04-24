From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.phpPackages.apc installation failed
Date: Fri, 24 Apr 2015 13:53:11 +0000
Message-ID: <7518.c95939211@nixpkgs.nixlore.dev>
In-Reply-To: <7518@nixpkgs.nixlore.dev>
References: <7518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7518#issuecomment-95939211
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've fixed link but recieved

```
/tmp/nix-build-php-APC-3.1.13.drv-0/APC-3.1.13/apc_cache.c: In function '_apc_cache_user_update':
/tmp/nix-build-php-APC-3.1.13.drv-0/APC-3.1.13/apc_cache.c:818:63: error: 'IS_CONSTANT_INDEX' undeclared (first use in this function)
             switch(Z_TYPE_P((*slot)->value->data.user.val) & ~IS_CONSTANT_INDEX) {
                                                               ^
/tmp/nix-build-php-APC-3.1.13.drv-0/APC-3.1.13/apc_cache.c:818:63: note: each undeclared identifier is reported only once for each function it appears in
/tmp/nix-build-php-APC-3.1.13.drv-0/APC-3.1.13/apc_cache.c:820:22: error: 'IS_CONSTANT_ARRAY' undeclared (first use in this function)
                 case IS_CONSTANT_ARRAY:
                      ^
Makefile:186: recipe for target 'apc_cache.lo' failed
make: *** [apc_cache.lo] Error 1
```

Can you create a patch?
