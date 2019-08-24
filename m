From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scrcpy: 1.8 -> 1.10
Date: Sat, 24 Aug 2019 11:58:33 +0000
Message-ID: <67383.c524544626@nixpkgs.nixlore.dev>
In-Reply-To: <67383@nixpkgs.nixlore.dev>
References: <67383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67383#issuecomment-524544626
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on darwin https://github.com/NixOS/nixpkgs/pull/67383/checks?check_run_id=202217794

```
[33/38] Compiling C object 'app/a172ced@@test_queue@exe/tests_test_queue.c.o'.
FAILED: app/a172ced@@test_queue@exe/tests_test_queue.c.o
/nix/store/4yhnj6g8ixx31jgil477xrir5y3n39im-clang-wrapper-7.1.0/bin/cc -Iapp/a172ced@@test_queue@exe -Iapp -I../app -I../app/src -I/nix/store/gl5yaaflmwpap4sxnbjjck243lpzcpys-ffmpeg-3.4.6-dev/include -I/nix/store/0pn4dchsfz57xi5b3dnwci44krnd53g2-SDL2-2.0.9-dev/include/SDL2 -Xclang -fcolor-diagnostics -pipe -std=c11 -D_THREAD_SAFE -MD -MQ 'app/a172ced@@test_queue@exe/tests_test_queue.c.o' -MF 'app/a172ced@@test_queue@exe/tests_test_queue.c.o.d' -o 'app/a172ced@@test_queue@exe/tests_test_queue.c.o' -c ../app/tests/test_queue.c
../app/tests/test_queue.c:12:5: error: use of undeclared identifier 'NULL'
    queue_init(&queue);
    ^
../app/src/queue.h:16:40: note: expanded from macro 'queue_init'
    (void) ((PQ)->first = (PQ)->last = NULL)
                                       ^
../app/tests/test_queue.c:19:5: error: use of undeclared identifier 'NULL'
    queue_push(&queue, next, &v1);
    ^
../app/src/queue.h:52:29: note: expanded from macro 'queue_push'
        (ITEM)->NEXTFIELD = NULL; \
                            ^
../app/tests/test_queue.c:20:5: error: use of undeclared identifier 'NULL'
    queue_push(&queue, next, &v2);
    ^
../app/src/queue.h:52:29: note: expanded from macro 'queue_push'
        (ITEM)->NEXTFIELD = NULL; \
                            ^
3 errors generated.
ninja: build stopped: subcommand failed.
```
