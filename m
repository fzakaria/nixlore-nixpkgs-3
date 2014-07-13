From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Have nix-env ignore special files within source trees
Date: Sun, 13 Jul 2014 22:38:36 +0000
Message-ID: <3265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3265
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use `hdevtools` while I develop in Haskell, and this tool creates socket files in each directory named `.hdevtools.sock`.  The presence of these files causes `nix-build` to abort saying: "Unsupported file type".

Since these files can never be checksummed, can we just ignore them?  This would save me the time of always having to then delete them, and rerun my command again.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3265
