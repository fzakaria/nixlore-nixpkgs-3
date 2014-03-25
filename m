From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pyopengl: Bump to 3.0.2 and hack the library loading to make it work.
Date: Tue, 25 Mar 2014 21:23:50 +0000
Message-ID: <2034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2034
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With these sed's, pyopengl actually works. The problem is that it's relying on ctypes.util.find_library to map short library names to lib_.so, which *invokes the linker_ ... The sed's hack it so it just passes lib*.so to dlopen.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2034
base-commit: af89e63bf73f43b094958c2b744ada1731d37f8a
