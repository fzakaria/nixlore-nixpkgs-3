From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnn: Fix configuration file
Date: Sun, 05 Apr 2020 21:41:29 +0000
Message-ID: <80878.c609489105@nixpkgs.nixlore.dev>
In-Reply-To: <80878@nixpkgs.nixlore.dev>
References: <80878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80878#issuecomment-609489105
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MilesBreslin thanks for sharing that. So I checked out your branch, downloaded your example `config.h`, and then ran as follows:
```
~/nixpkgs> git branch                                                                                                                                                                               
* (HEAD detached at MilesBreslin/nnn_config)
~/nixpkgs> nix-build -E 'with import ~/nixpkgs {}; nnn.override { conf = "/home/aaron/config.h"; }'
...
src/nnn.c: In function 'setup_config':
src/nnn.c:6317:2: error: unknown type name 'bool'
 6317 |  bool xdg = FALSE;
      |  ^~~~
src/nnn.c:6317:13: error: 'FALSE' undeclared (first use in this function)
 6317 |  bool xdg = FALSE;
      |             ^~~~~
src/nnn.c:6335:9: error: 'TRUE' undeclared (first use in this function)
 6335 |   xdg = TRUE;
      |         ^~~~
src/nnn.c: At top level:
src/nnn.c:6410:8: error: unknown type name 'bool'
 6410 | static bool set_tmp_path(void)
      |        ^~~~
```

Seems like some c++ to c type errors. I assume I'm doing something obviously wrong... care to point it out? Thanks!
