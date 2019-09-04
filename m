From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xbps: 0.56 -> 0.57
Date: Wed, 04 Sep 2019 08:49:33 +0000
Message-ID: <68060.r283466202@nixpkgs.nixlore.dev>
In-Reply-To: <68060@nixpkgs.nixlore.dev>
References: <68060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68060#pullrequestreview-283466202
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails to build:
```
builder for '/nix/store/fjmr3qms3kpya339skr1k06aaw1xmyif-xbps-0.57.drv' failed with exit code 2; last 10 log lines:
  main.c: In function 'rcv_load_file':
  main.c:195:2: error: ignoring return value of 'fread', declared with attribute warn_unused_result [-Werror=unused-result]
    (void)fread(rcv->buf, sizeof(char), rcv->len, file);
    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  cc1: all warnings being treated as errors
  make[2]: *** [../../mk/prog.mk:45: main.o] Error 1
  make[2]: Leaving directory '/build/source/bin/xbps-checkvers'
  make[1]: *** [../mk/subdir.mk:3: all] Error 1
  make[1]: Leaving directory '/build/source/bin'
  make: *** [Makefile:15: all] Error 1
cannot build derivation '/nix/store/r5awh43v8d9w02999c4lbgczbywspljh-env.drv': 1 dependencies couldn't be built
[1 built (1 failed), 4 copied (0.4 MiB), 0.2 MiB DL]
```
