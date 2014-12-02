From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bridge networking fails in tests
Date: Tue, 02 Dec 2014 12:04:05 +0000
Message-ID: <5204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5204
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
virtualisation.vlans = [ 1 2 ];
networking.bridges = {
  cbr0.interfaces = [ "eth2" ];
};
networking.interfaces = {
  cbr0 = {
    ipAddress = "10.10.1.1";
    prefixLength = 24;
  };
};
```

with:

```
Failed assertions:
- The networking.interfaces.eth2 must not have any defined ips when it is a slave.
```

@wkennington

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5204
