From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Filesystems assertion
Date: Fri, 28 Nov 2014 12:14:36 +0000
Message-ID: <5164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5164
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have to provide a way to check if `fsType` that was given can be supported.
I mean, that if we create smth like

```
  fileSystems."/ceph" = { 
      ...
      fsType = "ceph";
      ...
    };
```

And `ceph` isn't installed then this won't be mounted and system won't switch to a new generation and will go into systemd's rescue mode.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5164
