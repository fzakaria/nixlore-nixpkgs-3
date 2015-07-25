From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libcxxStdenv broken on linux
Date: Sat, 25 Jul 2015 19:46:02 +0000
Message-ID: <8988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8988
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed this issue in 172ed10426df966ee5df76a1ef18f683698fe23f (see also #8546 and #8549). @pikajude reverted this commit without discussion in b62baacbc177cf799d88c2b519015a13ef91891c. I assume this was due to an unspecified error he alluded to at https://github.com/pikajude/nixpkgs/commit/172ed10426df966ee5df76a1ef18f683698fe23f#commitcomment-11921957. As can be seen there, I tried to get more information so his issue could be correctly fixed, but now we're back where we started.

I use libcxxStdenv for some of my projects, and need it to be functional on linux. I had assumed the merge was good until I pulled nixpkgs master today, seeking to update my development tools, and found the revert. I don't understand why this commit was reverted with no meaningful discussion. At the very least, I'd like to hear the details of what, if any, issues actually exist with the fix on OSX, so that I can attempt to fix them. As discussed in the above links, the previous--and now once again current--behavior of libcxxStdenv was clearly wrong, and should not remain on any platform.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8988
