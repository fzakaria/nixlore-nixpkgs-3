From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Grsecurity does not work in virtualbox
Date: Thu, 19 Mar 2015 22:48:53 +0000
Message-ID: <6905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6905
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, i wanted to test grsecurity in virtualbox, but it does not seem to boot. This is my config

```
    security.grsecurity = {
      enable = true;
      stable = true;
      config = {
        system = "server";
        hardwareVirtualisation = false;
        virtualisationSoftware = "virtualbox";
      };
    };
```

Kernel crashes at boot with some error indicating that execution of init is not possible for some reason, but i did not investigate this problem future.

@thoughtpolice do you have any idea what could be the problem?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6905
