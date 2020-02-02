From: "masaeedu" <masaeedu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-interactive-rebase-tool: init
Date: Sun, 02 Feb 2020 07:26:15 +0000
Message-ID: <79078.c581106939@nixpkgs.nixlore.dev>
In-Reply-To: <79078@nixpkgs.nixlore.dev>
References: <79078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79078#issuecomment-581106939
X-GitHub-Login: masaeedu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 Perhaps this has something to do with the terminal in which the Nix derivation is being built? When I try to build the derivation locally in my Konsole terminal (which supports true color) it works correctly:

```
test result: ok. 174 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out

installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pvdr6lsg80bkzq6apnml9h66fqwb2y41-git-interactive-rebase-tool-1.2.1
shrinking /nix/store/pvdr6lsg80bkzq6apnml9h66fqwb2y41-git-interactive-rebase-tool-1.2.1/bin/interactive-rebase-tool
strip is /nix/store/7bhi29ainf5rjrk7k7wyhndyskzyhsxh-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pvdr6lsg80bkzq6apnml9h66fqwb2y41-git-interactive-rebase-tool-1.2.1/bin
patching script interpreter paths in /nix/store/pvdr6lsg80bkzq6apnml9h66fqwb2y41-git-interactive-rebase-tool-1.2.1
checking for references to /build/ in /nix/store/pvdr6lsg80bkzq6apnml9h66fqwb2y41-git-interactive-rebase-tool-1.2.1...
/nix/store/pvdr6lsg80bkzq6apnml9h66fqwb2y41-git-interactive-rebase-tool-1.2.1
```

I'm not super familiar with the Nixpkgs contribution processes. Would the appropriate step from here on be to comment out the terminal specific tests using a patch?
