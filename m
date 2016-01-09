From: "lfam" <lfam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: w3m fails to do any SSL certificate checking, uses insecure crypto
Date: Sat, 09 Jan 2016 02:34:58 +0000
Message-ID: <12257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12257
X-GitHub-Login: lfam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Out of the box, w3m does not verify SSL certificates at all. You can test it against a server that has an expired cert, such as fmrl.me.

It also uses broken protocols such as SSLv2 and SSLv3, as well as broken ciphers, hash functions, and "export ciphers" that were broken from the start.

There appears to be no upstream at this point. The other distros all maintain a bunch of patches to try to keep w3m going, since it is a very nice browser from the user's point of view.

I recently updated [0] GNU Guix's w3m package to fix the basic SSL issues. Feel free to copy it. The patches I adapted are from all over the net. I took them from Debian's fork [1], which is very active.

[0]
http://git.savannah.gnu.org/cgit/guix.git/commit/?id=62339e2d493bf87a3aabe12e45458581e9705d83

[1]
http://anonscm.debian.org/cgit/collab-maint/w3m.git

Our bug report:
http://debbugs.gnu.org/cgi/bugreport.cgi?bug=16791

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12257
