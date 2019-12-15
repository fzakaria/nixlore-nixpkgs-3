From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.python27Packages.Babel tests fail with unicode error
Date: Sun, 15 Dec 2019 02:24:39 +0000
Message-ID: <74904.c565771090@nixpkgs.nixlore.dev>
In-Reply-To: <74904@nixpkgs.nixlore.dev>
References: <74904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74904#issuecomment-565771090
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me it looks like `glibcLocales` are needed with glibc (normal `python27Packages.Babel`) -- but not with Python 3, and Python 3 also works with musl without problems.

So it seems to be a Python 2 problem, not a musl problem. I'll make a PR.
