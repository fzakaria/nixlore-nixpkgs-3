From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Default firewall drops Chromecast packets
Date: Fri, 27 Jun 2014 15:40:47 +0000
Message-ID: <3107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3107
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See http://askubuntu.com/a/326224/177448 , basically chromecast needs multicast udp packets allowed in from the local network.

The rule being proposed is `iptables -I INPUT -p udp -m udp --dport 32768:61000 -j ACCEPT` but that doesn't limit to local network. A smarter rule would be nice but with mobile devices the network can change without the firewall rules changing and there doesn't seem to be a way to ask iptables to allow only from local networks.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3107
