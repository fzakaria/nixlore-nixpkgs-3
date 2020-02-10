From: "leira" <leira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failed to install lumo because of `repo1.maven.org: Name or service not known`
Date: Mon, 10 Feb 2020 23:44:16 +0000
Message-ID: <79781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79781
X-GitHub-Login: leira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had lumo installed in my Nix on Debian setup. Today, I try to update my system, I met this build error for lumo: `java.net.UnknownHostException: repo1.maven.org: Name or service not known` . The failure log is here: https://pastebin.com/wWQrhY7Y.

I tried to ping repo1.maven.org and could reach it. I wonder if it is a Nix sandbox thing?
```
Caused by: java.net.UnknownHostException: repo1.maven.org: Name or service not known
        at java.base/java.net.Inet6AddressImpl.lookupAllHostAddr(Native Method)
        at java.base/java.net.InetAddress$PlatformNameService.lookupAllHostAddr(InetAddress.java:929)
        at java.base/java.net.InetAddress.getAddressesFromNameService(InetAddress.java:1515)
        at java.base/java.net.InetAddress$NameServiceAddresses.get(InetAddress.java:848)
        at java.base/java.net.InetAddress.getAllByName0(InetAddress.java:1505)
        at java.base/java.net.InetAddress.getAllByName(InetAddress.java:1364)
        at java.base/java.net.InetAddress.getAllByName(InetAddress.java:1298)
        at org.apache.http.impl.conn.SystemDefaultDnsResolver.resolve(SystemDefaultDnsResolver.java:45)
        at org.apache.http.impl.conn.DefaultClientConnectionOperator.resolveHostname(DefaultClientConnectionOperator.java:263)
        at org.apache.http.impl.conn.DefaultClientConnectionOperator.openConnection(DefaultClientConnectionOperator.java:162)
        at 
...
```
I'm on Nix unstable, with nixpkgs version "20.03pre211998.57ed5db343f":
```
$ nix-instantiate --eval -E '(import <nixpkgs> {}).lib.version'
"20.03pre211998.57ed5db343f"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79781
