From: "ktosiek" <ktosiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add sstp client.
Date: Thu, 29 Jan 2015 23:46:23 +0000
Message-ID: <6064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6064
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds sstp-client - VPN client for Microsoft's SSTP protocol. I've tested this with my job VPN, and it works without problems.

One thing I'm not sure about in the expression is extending configureFlags in preConfigure, but just adding a flag with "$out" to the configureFlags attribute didn't work (it seems like literal "$out" was passed in the ./configure arguments) - is there some better way to do this?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6064
base-commit: 0b9e2f8798a2aa08282e5a6d53fb537c3f5bef55
