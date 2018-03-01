From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gecode_3: use bash to run "configure", fix error
Date: Thu, 01 Mar 2018 16:17:49 +0000
Message-ID: <36171.c369644473@nixpkgs.nixlore.dev>
In-Reply-To: <36171@nixpkgs.nixlore.dev>
References: <36171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36171#issuecomment-369644473
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36171&attempt_id=1c3fd7d2-f5cd-4a19-9b4c-07f6b26511d2)

Partial log (click to expand)
```
./gecode/support/thread/pthreads.hpp:109:71: warning: throw will always call terminate() [-Wterminate]
       throw OperatingSystemError("Event::~Event[pthread_cond_destroy]");
                                                                       ^
./gecode/support/thread/pthreads.hpp:109:71: note: in C++11 destructors default to noexcept
./gecode/support/thread/pthreads.hpp:111:72: warning: throw will always call terminate() [-Wterminate]
       throw OperatingSystemError("Event::~Event[pthread_mutex_destroy]");
                                                                        ^
./gecode/support/thread/pthreads.hpp:111:72: note: in C++11 destructors default to noexcept
building of '/nix/store/ap820p2vpjskpfc5k3shdwzf98spd64d-gecode-3.7.3.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/ap820p2vpjskpfc5k3shdwzf98spd64d-gecode-3.7.3.drv' failed
```
