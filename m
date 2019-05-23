From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: 5.0 -> 5.1
Date: Thu, 23 May 2019 09:27:49 +0000
Message-ID: <61927.c495140875@nixpkgs.nixlore.dev>
In-Reply-To: <61927@nixpkgs.nixlore.dev>
References: <61927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61927#issuecomment-495140875
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried re-running the check phase but it still fails 2 tests:
```
ioprio-Xverbose.gen.test: failed test: ../../strace -a18 -e trace=ioprio_get,ioprio_set -Xverbose ../ioprio-Xverbose output mismatch
FAIL ioprio-Xverbose.gen.test (exit status: 1)
[...]
strace-log-merge-suffix.test: failed test: strace-log-merge output mismatch
FAIL strace-log-merge-suffix.test (exit status: 1)
```

Also noticed it's slightly faster to build with `enableParallelBuilding = true;`
Otherwise it builds fine on nixos.
