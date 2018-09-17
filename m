From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: It takes two separate LLVM builds to build mesa
Date: Mon, 17 Sep 2018 03:52:33 +0000
Message-ID: <46768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46768
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm doing some experimentation with the darwin stdenv and noticed that not only was I building LLVM 5, which is expected in my stdenv, but also LLVM 3.9 and LLVM 6. It turns out that mesa explicitly asks for LLVM 6 (which might be reasonable) and also depends on valgrind, which explicitly asks for 3.9.

This might all be reasonable in isolation (I'm not familiar with any of those packages), but the overall result is that it takes a really really really long time to experiment 😄

I'm marking this as closure size to indicate _build_ closure size, which feels excessive. Feel free to close if this is actually the best we can do.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46768
