From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to install/use a specific package version?
Date: Tue, 26 Sep 2017 06:01:59 +0000
Message-ID: <9682.c332095059@nixpkgs.nixlore.dev>
In-Reply-To: <9682@nixpkgs.nixlore.dev>
References: <9682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9682#issuecomment-332095059
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been debating with myself of whether to pin the nix-shell to a commit hash of nixpkgs or to leave it to the OS using `<nixpkgs>` variable. My OS itself still pins the `<nixpkgs>`. The advantage of this is that every nix-shell uses the same set of nixpkg expressions, reducing the need to hold many sets of nixpkgs, and also reducing the "build" time that occurs every time you run `nix-shell` (since they all sharing the same set). However this means the dev environments aren't a fully specified closed expression. If I pin each `shell.nix` to a particular hash of `nixpkgs`, what happens when GC runs after I update my OS pinned nixpkgs? Will it wipe out all the dependencies of `shell.nix` forcing it to rebuild/redownload stuff when I next run `nix-shell`?
