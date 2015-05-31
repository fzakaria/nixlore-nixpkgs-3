From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openafs build broken
Date: Sun, 31 May 2015 06:52:25 +0000
Message-ID: <8083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8083
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's an unclosed `"` in the preconfigure phase: https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/openafs-client/default.nix#L38, which causes this to fail.

I still can't get it to build, due, I believe (though I cannot find the mailing list post to confirm this) that this is due to a buggy version of openafs. Version 1.6.11 with kernel 4.0 works fine for me, however.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8083
