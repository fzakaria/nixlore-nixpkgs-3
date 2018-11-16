From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Should simple setcap/setuid modules be kept in NixOS?
Date: Fri, 16 Nov 2018 22:51:45 +0000
Message-ID: <50480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50480
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

There's quite a few NixOS modules that do nothing more than set up a "security.wrappers" configuration for a single binary. This seems like a bad idea to me. My concern is that it obscures what is going on behind the scenes from the user. When you enable these modules, it is not exactly clear what it is doing. Having users explicitly make these programs setuid via the ```security.wrappers``` interface seems like the best policy. Given the very serious security concerns, I want users to know very clearly what they are making setuid/setgid. Almost all of these programs will work just fine via ```sudo``` invocations.

From just a maintenance perspective, this also feels like it could lead to potentially buggy or insecure modules. Here is a full list of some of the modules I am talking about:

- security.pam.usb
- security.chromiumSuidSandbox
- programs.mtr
- programs.iftop
- programs.slock
- programs.firejail
- programs.udevil
- programs.wireshark
- programs.kbdlight
- programs.wavemon
- services.mail

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50480
