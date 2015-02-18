From: "mbsulliv" <mbsulliv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Consider bundling the .config file used to build the kernel as part of the linux-$(uname -r) package
Date: Wed, 18 Feb 2015 23:04:27 +0000
Message-ID: <6444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6444
X-GitHub-Login: mbsulliv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to reproduce the exact kernel build that was distributed as part of NixOS 14.12 so that I can build a kernel module and have the modversion information match up.  However, I don't know the exact settings that were used.

Can the .config file that was used to build the kernel be bundled inside future linux-$(uname -r) packages to make this process easier in the future?  In other words, currently in my /nix/store/...linux-3.14.29 package I have three top-level items: lib/, bzImage, and System.map.  I'd like to see the .config (possibly renamed to "config.txt" or similar) as the fourth top-level item in the package.

On a related note, can someone publish what .config file was actually used to generate the 14.12 (kernel 3.14.29) release?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6444
