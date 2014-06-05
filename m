From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add system.unsafeOverrides to quick replace system dependencies
Date: Thu, 05 Jun 2014 16:45:33 +0000
Message-ID: <2837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2837
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example usage for the current openssl bug:

```
  system.securityUpdates = with pkgs; [
    ({ old = openssl;
       new = callPackage /path/to/new/openssl {
         fetchurl = fetchurlBoot;
         cryptodevHeaders = linuxPackages.cryptodev.override {
           fetchurl = fetchurlBoot;
           onlyHeaders = true;
         };
       };
    })
  ];
```

I only did nixos-rebuild build because I've a little of fear :P is what I did safe?
@edolstra 

If you intend to merge, please feel free to change it at your discretion, as long as we have a way to replace dependencies for security updates in configuration.nix, I'm fine.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2837
base-commit: 5f987d99e82a836a57589a9fc4b9c6b6c2563f3b
