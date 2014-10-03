From: "solatis" <solatis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networking.nameservers input incorrectly processed when 127.0.0.1 is one of the nameservers
Date: Fri, 03 Oct 2014 13:30:13 +0000
Message-ID: <4376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4376
X-GitHub-Login: solatis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As soon as you add "127.0.0.1" to your list of networking.nameservers, /etc/resolv.conf seems to be reduced to only 127.0.0.1 as the nameserver. For example,

`networking.nameservers = [ "8.8.8.8" "8.8.4.4" "127.0.0.1" ];`

results in a /etc/resolv.conf of

`nameserver 127.0.0.1`

while

`networking.nameservers = [ "8.8.8.8" "8.8.4.4" "1.2.3.4" ];`

results in a /etc/resolv.conf of 

`nameserver 8.8.8.8`
`nameserver 8.8.4.4`
`nameserver 1.2.3.4`

I ran into this bug in my specific use case where I sometimes have a local dns server running, and want to use other nameservers as a fallback.

This bug is confirmed by multiple people in #nixos.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4376
