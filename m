From: "thorstenweber83" <thorstenweber83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libredwg: init at 0.10.1
Date: Sun, 27 Oct 2019 19:00:19 +0000
Message-ID: <71864.c546723330@nixpkgs.nixlore.dev>
In-Reply-To: <71864@nixpkgs.nixlore.dev>
References: <71864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71864#issuecomment-546723330
X-GitHub-Login: thorstenweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the cause of the python 3 failure:

configure somehow detects ncurses as "python extra library",
then tries to link against it and fails.
```
# config.log:1758:
configure:16470: checking python extra libraries
configure:16477: result:  -lpthread -ldl -lcrypt -lncurses -lutil -lm
[...]
configure:16532: gcc -o conftest -g -O2  -I/nix/store/4g2ilwnk4mj4g68rc52kygx7gcqxnjd0-python3-3.7.5/include/python3.7m  -Xlinker -export-dynamic conftest.c -L/nix/store/4g2ilwnk4mj4g68rc52kygx7gcqxnjd0-python3-3.7.5/lib -L/nix/store/4g2ilwnk4mj4g68rc52kygx7gcqxnjd0-python3-3.7.5/lib -lpython3.7m  -lpthread -ldl -lcrypt -lncurses -lutil -lm >&5
/nix/store/cg0k49h66nkdqx6ccwnqr0i4q0fnfznc-binutils-2.31.1/bin/ld: cannot find -lncurses 
```

When building with pyhon2 on the other hand, no ncurses (or crypt for that matter) "extra libraries" are detected:
```
# config.log:1758:
configure:16470: checking python extra libraries
configure:16477: result:  -lpthread -ldl  -lutil -lm
```

Adding ncurses as dependency helps, but feels strange because it's not really a dependency of this library.
