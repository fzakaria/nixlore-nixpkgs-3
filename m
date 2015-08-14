From: "unjordy" <unjordy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] netatalk: 3.1.0 -> 3.1.7 with ehmry's service module and bug fixes
Date: Fri, 14 Aug 2015 07:40:54 +0000
Message-ID: <9245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9245
X-GitHub-Login: unjordy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I needed Netatalk in order to use my NixOS NAS as a Time Machine server, so I updated the netatalk package to 3.1.7, fixed some issues, and included the service module and configuration patch written by @ehmry with some bug fixes. Some of the improvements I made are:
- ACL support, which is required for the current version to build
- PAM authentication
- The service module now opens the proper TCP port
- services.netatalk.extraConfig now works as it should
- The required directory /var/lib/netatalk/CNID is now created if it doesn't exist

Now the service runs without logging any CNID or authentication errors. I've tested it using my NixOS NAS running on the unstable channel with these changes merged, serving files to my Mac running OS X Yosemite with no issues. Time Machine backups seem to be working just fine as well.

@jcumming

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9245
base-commit: e0bacc0b39a48912473eb1ce9a3bde71d34faec4
