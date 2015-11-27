From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gcc wrapper has undeclared runtime dependency on coreutils in PATH
Date: Fri, 27 Nov 2015 17:20:21 +0000
Message-ID: <11307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11307
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

while playing around with the new docker integration (https://github.com/NixOS/nixpkgs/pull/11156), I ran into an issue that the gcc wrapper isn't self contained - it depends on someone else having set the PATH to include coreutils. the wrapper should either set the path itself, or use absolute paths. Here's what I see.
```
[anders@gurney:~/playground/nix-docker]
$ cat gcc.nix 
with import <nixpkgs> { };
with dockerTools;

rec {
  image = buildImage {
    name = "gcc";
    config = {
      Cmd = [ "${gcc}/bin/gcc" ];
    };
  };
}
[anders@gurney:~/playground/nix-docker]
$ nix-build gcc.nix -Q -A image && sudo docker load -i result && sudo docker run --rm gcc
/nix/store/wxzm781xqshv47sz2siznwjq6jhncq7l-gcc.tar.gz
/nix/store/4n9yj90rdggqcx34ylbshryg3rf9cqpj-gcc-wrapper-4.9.3/nix-support/add-flags.sh: line 5: cat: command not found
/nix/store/4n9yj90rdggqcx34ylbshryg3rf9cqpj-gcc-wrapper-4.9.3/nix-support/add-flags.sh: line 17: cat: command not found
/nix/store/4n9yj90rdggqcx34ylbshryg3rf9cqpj-gcc-wrapper-4.9.3/nix-support/add-flags.sh: line 25: cat: command not found
gcc: fatal error: no input files
compilation terminated.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11307
