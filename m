From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-minipli: Init at 4.9.40
Date: Sat, 05 Aug 2017 01:24:42 +0000
Message-ID: <27935.c320384138@nixpkgs.nixlore.dev>
In-Reply-To: <27935@nixpkgs.nixlore.dev>
References: <27935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27935#issuecomment-320384138
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

grsecurity test:
```bash
[...]
machine: exit status 0
machine# [    8.510248] PAX: execution attempt in: <heap>, 02a4d000-02a70000 02a4d000
machine# [    8.510251] PAX: terminating task: /nix/store/lhd47iy9x0lcvkrf2in04v226xxrg8cs-paxtest-0.9.15/lib/paxtest/mprotheap(mprotheap):743, uid/euid: 0/0, PC: 0000000002a4ee90, SP: 00007bea936e3e38
4 out of 4 tests succeeded
test script finished in 9.78s
cleaning up
killing machine (pid 110)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-grsecurity.drv-0/vde1.ctl': Directory not empty
/nix/store/ky92lhhrmxx6j8vf35pmfcky8fffyzvi-vm-test-run-grsecurity
```
