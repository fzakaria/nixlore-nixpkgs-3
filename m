From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dropbox-cli: minor refactoring to play nice with dropbox
Date: Tue, 12 Apr 2016 21:32:45 +0000
Message-ID: <14077.c209112179@nixpkgs.nixlore.dev>
In-Reply-To: <14077@nixpkgs.nixlore.dev>
References: <14077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14077#issuecomment-209112179
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we please revert this patch? It renames a binary that is meant to be used from the command line.
It's idiomatic on every distribution to call `dropbox status`, ... from the shell and renaming this to `dropbox-cli` is frankly stupid. Yes, the `dropbox` binary from the `dropbox` package collides with the one from `dropbox-cli`, but it's not to be used from the command line, so you wouldn't put `dropbox` into the system profile anyway. **If** you want to enable putting `dropbox` into your system profile w/o collision, the proper way is to rename the binary from the `dropbox` package or move it out from `/bin`.

cc @jagajaga @peterhoeg
