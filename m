From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: connman: containers interfaces should be blacklisted
Date: Thu, 03 Sep 2015 04:56:04 +0000
Message-ID: <9628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9628
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

While using `connman`, interfaces made by containers are enabled and `connman` will connect to them when wifi is lost.

Adding the following to `/etc/connman/main.conf` should fix it
```
[General]
NetworkInterfaceBlacklist=vmnet,vboxnet,virbr,ifb,ve
```
but for some reason, `/etc/connman/main.conf` seems ignored.

`journalctl` log after restarting connman:
```
 9月 03 13:49:59 alpha connmand[20360]: ve-test {create} index 23 type 1 <ETHER>
 9月 03 13:49:59 alpha connmand[20360]: ve-test {RX} 25 packets 70723 bytes
 9月 03 13:49:59 alpha connmand[20360]: ve-test {TX} 466 packets 80684 bytes
 9月 03 13:49:59 alpha connmand[20360]: ve-test {update} flags 36866 <DOWN>
 9月 03 13:49:59 alpha connmand[20360]: ve-test {newlink} index 23 address 4E:F9:81:71:C0:13 mtu 1500
 9月 03 13:49:59 alpha connmand[20360]: ve-test {newlink} index 23 operstate 2 <DOWN>
 9月 03 13:49:59 alpha connmand[20360]: Adding interface ve-test [ ethernet ]
```
Having containers interfaces blacklisted by default would be nice.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9628
