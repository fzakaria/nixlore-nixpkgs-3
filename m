From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase: on Linux, symlink kbfsfuse, git-remote-keybase into main package
Date: Wed, 13 Feb 2019 18:24:15 +0000
Message-ID: <55679.c463310601@nixpkgs.nixlore.dev>
In-Reply-To: <55679@nixpkgs.nixlore.dev>
References: <55679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55679#issuecomment-463310601
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace I see, so we shouldn't even need this patch, since it should just be done for us -- and the build of `keybase` will contain everything we need? Is that my understanding? (FWIW, the kbfs version check here is actually non-fatal, but nice to fix, so it can be left for now)

If that's the case then I agree we shouldn't do this -- we should instead update keybase and drop the `kbfs` package instead, and ensure `keybase` includes working `git-remote-keybase`, etc. (In particular I didn't see any direct mention as to whether they will ship binaries with the same name or e.g. if they might fold `kbfsfuse` into a `keybase fuse` command or anything. So we'll at least need to look at the changes more closely to be sure.
