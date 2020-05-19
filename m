From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gambit: disable use of poll() on Darwin
Date: Tue, 19 May 2020 02:35:04 +0000
Message-ID: <88113.c630542125@nixpkgs.nixlore.dev>
In-Reply-To: <88113@nixpkgs.nixlore.dev>
References: <88113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88113#issuecomment-630542125
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that `epoll` isn't the same as `poll`. `epoll` is a more elaborate Linux-specific API, whereas `poll` is standard POSIX; since this is Darwin it's presumably the latter being referenced here, and Gambit's [`configure.ac`](https://github.com/gambit/gambit/blob/3c4d40de908ae03ca0e3d854edc2234ef401b36c/configure.ac#L1002-L1006) seems to confirm that. The commit message should probably be updated.
