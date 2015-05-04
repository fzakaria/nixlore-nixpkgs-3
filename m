From: "shen390s" <shen390s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incorrect example in builtinsreadDir path in Nix Package Manager Guide (Version 1.9pre4103_1f795f9)
Date: Mon, 04 May 2015 13:01:19 +0000
Message-ID: <7690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7690
X-GitHub-Login: shen390s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

builtins.readDirpath Returnthecontentsofthedirectorypathasasetmappingdirectoryentriestothecorresponding file type. For instance, if directory A contains a regular file B and another directory C, then builtins.readDir ./A will return the set
{ A = "regular"; B = "directory"; }
The possible values for the file type are "regular", "directory", "symlink" and "unknown".

The result should be:
{ B = "regular"; C = "directory"; }

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7690
