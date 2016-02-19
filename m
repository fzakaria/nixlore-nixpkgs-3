From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: escape sequences displayed verbatim in man ("xterm" terminfo is used)
Date: Fri, 19 Feb 2016 08:10:21 +0000
Message-ID: <7269.c186111542@nixpkgs.nixlore.dev>
In-Reply-To: <7269@nixpkgs.nixlore.dev>
References: <7269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7269#issuecomment-186111542
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try with `PAGER=less man man`, this breaks on NixOS but works on e.g. Arch and Ubuntu. The reason seems to be that they are pulling the `man` binary from the GNU `man-db` package, whereas we're using something different.
