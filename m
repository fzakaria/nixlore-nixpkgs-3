From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Switch Nixpkgs to using more NetBSD stuff for MUSL
Date: Thu, 31 May 2018 18:24:49 +0000
Message-ID: <41320.c393628288@nixpkgs.nixlore.dev>
In-Reply-To: <41320@nixpkgs.nixlore.dev>
References: <41320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41320#issuecomment-393628288
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41320&attempt_id=fcc50a99-ed74-49c4-b790-14f67995ef05)

Attempted: mg

Partial log (click to expand)
```
   n = (int)strtonum(buf, INT_MIN, INT_MAX, &err);
            ^~~~~~~~
            strtou
cscope.c: In function 'addentry':
cscope.c:498:11: warning: implicit declaration of function 'strtonum'; did you mean 'strtou'? [-Wimplicit-function-declaration]
  lineno = strtonum(t.lineno, INT_MIN, INT_MAX, &errstr);
           ^~~~~~~~
           strtou
builder for '/nix/store/j5w3541fhr07kap0x1jiv7qgcdrb7br0-mg-20171014.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/j5w3541fhr07kap0x1jiv7qgcdrb7br0-mg-20171014.drv' failed
```
