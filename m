From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DHCP gives ip to bridges
Date: Mon, 02 Sep 2019 20:53:09 +0000
Message-ID: <67966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67966
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Under NixOS the dhcp server is configured in a way that dhcp configures every interfaces available. Even bridge interfaces like macvtap. Which creates very very very confusing and had to debug ARP and network errors. Like described here: https://serverfault.com/questions/959667/kvm-bridge-networking-first-arp-packet-gets-answered-by-wrong-host


**To Reproduce**
Enable KVM create a virtual machine with bridged interface. You will see that the macvtap@interface will get an ip.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67966
