From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] fuse3: init at 3.1.1
Date: Mon, 11 Sep 2017 12:48:18 +0000
Message-ID: <28409.c328518522@nixpkgs.nixlore.dev>
In-Reply-To: <28409@nixpkgs.nixlore.dev>
References: <28409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28409#issuecomment-328518522
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just updated the PR (sorry for the delay, got a cold...).

Now all files provided by libfuse 2 and 3 should come from libfuse 3 as recommended (just in case). I've also added `fuse-common` (might be useful for udev) but I couldn't figure out a good way to use it for `fuse` and `fuse3` (since the latter would obviously cause an infinite recursion or I would have to use another approach with other disadvantages). Imho replacing the shared files from libfuse 2 with the ones from libfuse 3 / fuse-common and using priorities to avoid collision warnings was the best idea, but it isn't perfect... - Any suggestions to improve this are welcome :smile:

But at least this way should be backwards compatible. If it looks ok I'd run some final tests and merge it.
