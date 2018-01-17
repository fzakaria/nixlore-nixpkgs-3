From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] WIP: hydra: enable darwin build on 2017-11-21
Date: Wed, 17 Jan 2018 19:15:06 +0000
Message-ID: <33985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33985
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Enable hydra builds on macOS to support darwin-based ecosystem. Currently WIP, because of:
```
/nix/store/hgsbnqhg7zr5vbjazb250ac4wnj3cfhy-bash-4.4-p12/bin/bash ../../libtool  --tag=CXX   --mode=link clang++ -I/nix/store/x2r5fphb4gh7jp7brkfd92va40yp9hy0-boehm-gc-7.6.0-dev/include -I/nix/store/j72w
hnasj6hx49ipnjpc844ndr1b13mz-nix-unstable-1.12pre5849_74f75c85-dev/include/nix -Wall -I ../libhydra -g -O2 -std=c++17 -include nix/config.h   -o hydra-queue-runner hydra_queue_runner-hydra-queue-runner.o
 hydra_queue_runner-queue-monitor.o hydra_queue_runner-dispatcher.o hydra_queue_runner-builder.o hydra_queue_runner-build-result.o hydra_queue_runner-build-remote.o -L/nix/store/5a8601rl5434yaffvs6vlrvzf
z7qi730-boehm-gc-7.6.0/lib -L/nix/store/d7x3mh58yr5x913d172jl45zqw6ah19z-nix-unstable-1.12pre5849_74f75c85/lib -lnixmain -lnixexpr -lgc -lnixstore -lnixutil -lnixformat -lpqxx                           
libtool: link: clang++ -I/nix/store/x2r5fphb4gh7jp7brkfd92va40yp9hy0-boehm-gc-7.6.0-dev/include -I/nix/store/j72whnasj6hx49ipnjpc844ndr1b13mz-nix-unstable-1.12pre5849_74f75c85-dev/include/nix -Wall -I ..
/libhydra -g -O2 -std=c++17 -include nix/config.h -o hydra-queue-runner hydra_queue_runner-hydra-queue-runner.o hydra_queue_runner-queue-monitor.o hydra_queue_runner-dispatcher.o hydra_queue_runner-build
er.o hydra_queue_runner-build-result.o hydra_queue_runner-build-remote.o  -L/nix/store/5a8601rl5434yaffvs6vlrvzfz7qi730-boehm-gc-7.6.0/lib -L/nix/store/d7x3mh58yr5x913d172jl45zqw6ah19z-nix-unstable-1.12p
re5849_74f75c85/lib -lnixmain -lnixexpr /nix/store/5a8601rl5434yaffvs6vlrvzfz7qi730-boehm-gc-7.6.0/lib/libgc.dylib -L/nix/store/3v14j0vgq7iiwvwx8zllzzw9fx2ykasx-libatomic_ops-7.6.0/lib -lpthread -lnixsto
re -lnixutil -lnixformat -lpqxx                                                                                                                                                                           
Undefined symbols for architecture x86_64:
  "void nix::toJSON<std::__1::atomic<unsigned long long> >(std::__1::basic_ostream<char, std::__1::char_traits<char> >&, std::__1::atomic<unsigned long long> const&)", referenced from:
      State::dumpStatus(Connection&, bool) in hydra_queue_runner-hydra-queue-runner.o
ld: symbol(s) not found for architecture x86_64
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
```###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33985
base-commit: db0286b5f6cf85cd8c812a60da7258f8d42ca08c
