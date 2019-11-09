From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sublime3: open new link does not work
Date: Sat, 09 Nov 2019 10:46:02 +0000
Message-ID: <73077.c552088220@nixpkgs.nixlore.dev>
In-Reply-To: <73077@nixpkgs.nixlore.dev>
References: <73077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73077#issuecomment-552088220
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC libredirect is used to rewrite libc functions (like execve or fopen) that take file paths and rewrite those paths. For instance, /usr/bin/x is replaced by a proper store path.

I actually debugged this quite a bit while fixing another issue several months ago, so I may be able to take a closer look at the issue this weekend.

Regarding the Ubuntu issue: I'm not sure what might've gone wrong there, but I'd try to reproduce this as well :)
