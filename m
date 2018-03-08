From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-install doesn't appear to idempotently set passwords
Date: Thu, 08 Mar 2018 06:25:00 +0000
Message-ID: <36493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36493
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 17.09 ISO. I tried running nixos-install multiple times trying different password settings for a declared user configuration.

Even when I removed everything and just said `password = "abc123";` and after `nixos-install`, reboot, I still couldn't login. (It is possible that something else I'm doing is wrong, because `hashedPassword` doesn't work either).

Another major problem is the fact that running `nixos-install` each time results in reinstalling everything. This is pretty annoying as it lengthens the debug cycle when you can't actually login to your target system. There should be a way to continue from where it left off inside the `/mnt/nix/store`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36493
