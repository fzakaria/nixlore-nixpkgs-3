From: "hugdru" <hugdru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dig tool not compile with -DDIG_SIGCHASE , so no dnssec validation
Date: Fri, 30 Oct 2015 20:20:03 +0000
Message-ID: <10728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10728
X-GitHub-Login: hugdru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because, https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/dns/bind/default.nix , is not compiled with STD_CDEFINES="-DDIG_SIGCHASE=1"; export STD_CDEFINES . I cannot chase DNSSEC signature chains.

README - https://bazaar.launchpad.net/~ubuntu-branches/ubuntu/vivid/bind9/vivid/view/head:/README#L184
Same bug - https://bugs.launchpad.net/ubuntu/+source/bind9/+bug/257682
Other Info - http://www.crypt.gen.nz/papers/dns_security_2.html

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10728
