From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtwebengine does not build on darwin
Date: Tue, 13 Mar 2018 23:46:22 +0000
Message-ID: <36932.c372857073@nixpkgs.nixlore.dev>
In-Reply-To: <36932@nixpkgs.nixlore.dev>
References: <36932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36932#issuecomment-372857073
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for that. I just removed the check it the build proceeded some more..

Now there is a libtool error after adding libtool as a dependency.

```
[9/371] CC base/third_party/libevent/evdns.o
[10/371] CC base/third_party/libevent/evrpc.o
[11/371] CC base/third_party/libevent/event_tagging.o
[12/371] CC base/third_party/libevent/evutil.o
[13/371] CC base/third_party/libevent/log.o
[14/371] CC base/third_party/libevent/poll.o
[15/371] CC base/third_party/libevent/select.o
[16/371] CC base/third_party/libevent/signal.o
[17/371] CC base/third_party/libevent/kqueue.o
[18/371] CC base/third_party/libevent/strlcpy.o
[19/371] CXX base/allocator/allocator_check.o
[20/371] CXX base/files/file_posix.o
[21/371] CC base/third_party/libevent/http.o
[22/371] AR libevent.a
FAILED: libevent.a 
rm -f libevent.a && libtool -static -o libevent.a base/third_party/libevent/buffer.o base/third_party/libevent/evbuffer.o base/third_party/libevent/evdns.o base/third_party/libevent/event.o base/third_party/libevent/event_tagging.o base/third_party/libevent/evrpc.o base/third_party/libevent/evutil.o base/third_party/libevent/http.o base/third_party/libevent/log.o base/third_party/libevent/poll.o base/third_party/libevent/select.o base/third_party/libevent/signal.o base/third_party/libevent/strlcpy.o base/third_party/libevent/kqueue.o
Usage: /nix/store/gsarznl9jdshg7iq18idyj5pzlixmrgr-libtool-2.4.6/bin/libtool [OPTION]... [MODE-ARG]...
Try 'libtool --help' for more information.
libtool:   error: unrecognised option: '-static'
[23/371] CXX base/allocator/allocator_extension.o
[24/371] CXX base/values.o
[25/371] CXX base/base_paths.o
[26/371] CXX base/at_exit.o
[27/371] CXX base/trace_event/trace_log.o
ninja: build stopped: subcommand failed.
Command '['ninja', '-C', '/private/tmp/nix-build-qtwebengine-5.10.1.drv-0/qtwebengine-everywhere-src-5.10.1/src/3rdparty/chromium/tools/gn/out/Release', 'gn']' returned non-zero exit status 1
Building gn manually in a temporary directory for bootstrapping...
Project ERROR: GN build error!
make[2]: *** [Makefile:60: sub-gn-pro-make_first] Error 3
make[2]: Leaving directory '/private/tmp/nix-build-qtwebengine-5.10.1.drv-0/qtwebengine-everywhere-src-5.10.1/src/buildtools'
make[1]: *** [Makefile:54: sub-buildtools-make_first] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-qtwebengine-5.10.1.drv-0/qtwebengine-everywhere-src-5.10.1/src'
make: *** [Makefile:47: sub-src-make_first] Error 2
builder for ‘/nix/store/l0wfq75h3kahzy9fnksi747hj6xywkzy-qtwebengine-5.10.1.drv’ failed with exit code 2
error: build of ‘/nix/sto
```
