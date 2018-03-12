From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clean up branches
Date: Mon, 12 Mar 2018 15:33:32 +0000
Message-ID: <36755.c372352400@nixpkgs.nixlore.dev>
In-Reply-To: <36755@nixpkgs.nixlore.dev>
References: <36755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36755#issuecomment-372352400
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we start deleting branches, then our Git repo cannot be relied on anymore as a place where we can safely keep our sources. It means we should warn users that e.g. `fetchFromGitHub` might not work in the future because referenced revisions might disappear. Also, will there be a backup? What if we delete a branch and two years later realize it may have contained something useful? It all seems pretty risky just to make tab completion work better.

@shlevy Sure, force-pushes should be disabled but I don't think GitHub allows that for an entire repository. I also agree that creating new branches should be limited (e.g. only to collaborations between multiple people).
