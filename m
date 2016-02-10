From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networking.firewall: We are not good ICMP citizens by default
Date: Wed, 10 Feb 2016 23:09:44 +0000
Message-ID: <12927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12927
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default, ICMPv4 traffic is blackholed. This is disappointing, especially since the docs on `networking.firewall.allowPing` suggest that this is done for security reasons.

There should be a configuration option, perhaps called `networking.firewall.allowICMPv4`, which should permit all ICMPv4 traffic. (We can put things like ICMPv4 redirects behind `networking.firewall.allowUnsafeICMPv4Redirects` or something.)

Additionally, I'd like to humbly suggest that maybe we not default these options to `false`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12927
