From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS avahi test race condition?
Date: Tue, 08 Apr 2014 16:43:17 +0000
Message-ID: <2172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2172
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I understand, the avahi test tries to use mDNS to resolve hostnames:
```
21   testScript =
22     '' startAll;
23 
24        # mDNS.
25        $one->waitForUnit("network.target");
26        $one->succeed("avahi-resolve-host-name one.local | tee out >&2");
27        $one->succeed("test \"`cut -f1 < out`\" = one.local");
28        $one->succeed("avahi-resolve-host-name two.local | tee out >&2");
29        $one->succeed("test \"`cut -f1 < out`\" = two.local");
30 
31        $two->waitForUnit("network.target");
32        $two->succeed("avahi-resolve-host-name one.local | tee out >&2");
33        $two->succeed("test \"`cut -f1 < out`\" = one.local");
34        $two->succeed("avahi-resolve-host-name two.local | tee out >&2");
35        $two->succeed("test \"`cut -f1 < out`\" = two.local");
```
However, it seems that when node "one" tries to resolve `two.local` in line 29, node "two" may not be up yet, so the request may fail like this:
```
one: must succeed: avahi-resolve-host-name two.local | tee out >&2
one# Failed to resolve host name 'two.local': Timeout reached
one: exit status 0
one: must succeed: test "`cut -f1 < out`" = two.local
one: exit status 1
one: output: 
error: command `test "`cut -f1 < out`" = two.local' did not succeed (exit code 1)
command `test "`cut -f1 < out`" = two.local' did not succeed (exit code 1)
```
I suppose moving line 31 (`$two->waitForUnit("network.target");`) to right after line 25 (`$one->waitForUnit("network.target");`) would fix this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2172
