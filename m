From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strongswan: 5.7.1 -> 5.7.2
Date: Fri, 08 Mar 2019 15:16:13 +0000
Message-ID: <57072.c470963022@nixpkgs.nixlore.dev>
In-Reply-To: <57072@nixpkgs.nixlore.dev>
References: <57072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57072#issuecomment-470963022
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@basvandijk tested, it seems to be working (exit code 0):
```
...
carol: exit status 1
(10.03 seconds)
carol: running command: ping -c 1 alice
carol: exit status 0
(0.02 seconds)
(23.09 seconds)
(23.53 seconds)
collecting coverage data
carol: running command: test -e /sys/kernel/debug/gcov
carol: exit status 1
(0.00 seconds)
(0.00 seconds)
syncing
carol: running command: sync
carol: exit status 0
(0.11 seconds)
(0.11 seconds)
test script finished in 23.64s
cleaning up
killing carol (pid 595)
killing moon (pid 607)
killing alice (pid 619)
(0.00 seconds)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: vde_switch: Could not remove ctl dir '/build/vde0.ctl': Directory not emptyCould not remove ctl dir '/build/vde1.ctl': Directory not empty

copying 1 paths...
copying path '/nix/store/5qidr5jch0v6cfrm9wb7wrn2nvymsxpx-vm-test-run-strongswan-swanctl' from 'ssh://nixBuild@192.168.100.150'...
/nix/store/5qidr5jch0v6cfrm9wb7wrn2nvymsxpx-vm-test-run-strongswan-swanctl
```
