From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: blink 1.3.0 does not run because it cannot find libgnutls
Date: Mon, 08 Jun 2015 19:08:24 +0000
Message-ID: <8234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8234
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the python application blink 1.3.0 from master gives 'RuntimeError: cannot find libgnutls on this system'.
Running 'strace blink &> out' shows that it looks for libgnutls-deb0.so.28. There is no file called libgnutls-deb0.so.28 below /nix/store. There is libgnutls.so.28 though. Adding the folder where that file is found to the blink wrapper solves the problem.

I dont know how to fix this in the blink expression.
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/instant-messengers/blink/default.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8234
