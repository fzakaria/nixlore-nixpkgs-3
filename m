From: "PkmX" <PkmX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium-libpdf and pepper-flash support
Date: Wed, 12 Feb 2014 03:12:34 +0000
Message-ID: <1733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1733
X-GitHub-Login: PkmX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Google Chrome ships with their own improved non-free implementation of flash player and pdf viewer, which are compatible with chromium. Since both of them use the new ppapi which is only supported by chromium, they cannot reuse the current mozilla plugin wrappers and must be specifically wrapped for chromium.

I've done preliminary packaging for libpdf at b8d3b17, but it is not very pretty. While it works, `chromium` is actually wrapped twice. I think it would be good if we can refactor out the mozilla wrapper. Thoughts?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1733
