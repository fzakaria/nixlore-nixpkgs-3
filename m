From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Link to libraries through absolute paths?
Date: Fri, 10 May 2019 11:16:17 +0000
Message-ID: <24844.c491253291@nixpkgs.nixlore.dev>
In-Reply-To: <24844@nixpkgs.nixlore.dev>
References: <24844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24844#issuecomment-491253291
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, every executable (or at least every package) will have its own `lib` symlinks tree, which all need to be read from disk. Whereas in the current situation, you get a bunch of stat/open calls for paths that are already likely to be in the dentry cache (e.g. `${glibc}/lib/libfoo.so`).
