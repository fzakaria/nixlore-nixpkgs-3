From: "aragnon" <aragnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VM tests should not depend on any specific VM technology
Date: Sat, 06 Dec 2014 11:58:43 +0000
Message-ID: <5241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5241
X-GitHub-Login: aragnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to run some of the tests, which run some virtual machines with a virtual network automatically, but since the virtualbox module is already loaded, those don't work. 

The way this should work is that the system should detect which virtualization technologies are supported on the host system (which _might_ be NixOS) and then it should use whatever candidate works best. 

I am thinking of Xen, Virtualbox, and KVM.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5241
