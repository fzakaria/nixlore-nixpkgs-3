From: "ob7" <ob7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No way to set network broadcast address from config
Date: Sun, 28 May 2017 21:22:57 +0000
Message-ID: <26196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26196
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having difficulties doing a manual network setup from a configuration file.
I need to set the broadcast address manually on a network interface but I cannot seem to find a valid way to do so from a config file.
I've tried networking.dhcpcd.extraConfig = ''
  option broadcast-address 12.34.56.789
'';
But it doesn't make a difference when I run ifconfig -a, the broadcast address is still just 0.0.0.0.

Can someone with more experience tell me what I'm doing wrong?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26196
