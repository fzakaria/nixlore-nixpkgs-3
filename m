From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Archive fetched by fetchFromGitHub is unpacked regardless of hash check
Date: Thu, 20 Jun 2019 11:53:01 +0000
Message-ID: <63564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63564
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I was experimenting with fixing the ue4 package, and noticed that the archive, when fetched from fetchFromGitHub is unpacked regardless of the hash check.
Couldn't this be a possible security risk if say, something crazy like a code execution exploit was MITM'd in it's place or something else? (Although, the gzip and tar code is pretty solid)
We should be hash checking the sha256 of the archive before doing anything with it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63564
