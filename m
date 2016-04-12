From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dropbox: 3.14.7 -> 3.18.1
Date: Tue, 12 Apr 2016 23:14:07 +0000
Message-ID: <14639.c209145208@nixpkgs.nixlore.dev>
In-Reply-To: <14639@nixpkgs.nixlore.dev>
References: <14639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14639#issuecomment-209145208
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jagajaga So, what _was_ the idea "behind" it and what did you like about it? As far as I could tell, it was a case of "let's do the first thing that looks like fixing the problem". IMHO a non-existing problem for that matter.

Also, how are you running dropbox? I'm starting it via `dropbox start` in my `.xprofile` and since dropbox is usually quiet, I didn't even notice the breakage till now. I could go on about changes being labeled "minor refactoring" and then still breaking user scripts, but I'll leave that to imagination.

I understand that it's slightly confusing to have `dropbox` as well as `dropbox-cli` with the latter being the one that you actually want to install, but renaming an established CLI tool is far worse than not solving it at all.
Why not just rename the **packages**, not the binary: `dropbox -> dropbox-pkg` `dropbox-cli -> dropbox` and leaving `dropbox-cli` as a deprecated alias for `dropbox`? This would also solve the confusion without rolling a tool with a name different from _every other distribution_ as well as the vendor-intended name.
