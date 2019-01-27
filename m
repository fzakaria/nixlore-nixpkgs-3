From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chicken: fix egg installation by preserving compiled libdir
Date: Sun, 27 Jan 2019 00:13:22 +0000
Message-ID: <54109.c457877553@nixpkgs.nixlore.dev>
In-Reply-To: <54109@nixpkgs.nixlore.dev>
References: <54109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54109#issuecomment-457877553
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm calling chicken-install directly, which I thought should work too, but it doesn't:

```
$ $(nix-build -A chicken)/bin/chicken-install -sudo -test srfi-13
TCP connect timeout
TCP connect timeout
TCP connect timeout
building srfi-14
   /nix/store/8pnxzvc5jrajcihhcq9qxs6p0w8jkl41-chicken-5.0.0/bin/csc -host -D compiling-extension -J -s -setup-mode -I /home/infinisil/.chicken-install/cache/srfi-14 -C -I/home/infinisil/.chicken-install/cache/srfi-14 -O3 -d0 srfi-14.scm -o /home/infinisil/.chicken-install/cache/srfi-14/srfi-14.so
   /nix/store/8pnxzvc5jrajcihhcq9qxs6p0w8jkl41-chicken-5.0.0/bin/csc -setup-mode -static -I /home/infinisil/.chicken-install/cache/srfi-14 -emit-link-file /home/infinisil/.chicken-install/cache/srfi-14/srfi-14.link -host -D compiling-extension -c -unit srfi-14 -D compiling-static-extension -C -I/home/infinisil/.chicken-install/cache/srfi-14 -O3 -d0 srfi-14.scm -o /home/infinisil/.chicken-install/cache/srfi-14/srfi-14.static.o
   /nix/store/8pnxzvc5jrajcihhcq9qxs6p0w8jkl41-chicken-5.0.0/bin/csc -setup-mode -s -host -I /home/infinisil/.chicken-install/cache/srfi-14 -C -I/home/infinisil/.chicken-install/cache/srfi-14 -O3 -d0 srfi-14.import.scm -o /home/infinisil/.chicken-install/cache/srfi-14/srfi-14.import.so
  installing srfi-14
install: cannot create regular file '/nix/store/8pnxzvc5jrajcihhcq9qxs6p0w8jkl41-chicken-5.0.0/lib/chicken/9/srfi-14.o': Read-only file system

Error: shell command terminated with nonzero exit code
256
"sudo sh /home/infinisil/.chicken-install/cache/srfi-14/srfi-14.install.sh"
```
