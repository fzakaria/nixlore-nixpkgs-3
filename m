From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: Don't include not needed database options depending on type
Date: Sat, 27 Apr 2019 16:53:22 +0000
Message-ID: <60197.c487301859@nixpkgs.nixlore.dev>
In-Reply-To: <60197@nixpkgs.nixlore.dev>
References: <60197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60197#issuecomment-487301859
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't found a really good reproducer yet, but one (potentially big) difference between the test and my deployment is that I don't explicitly set `services.gitea.database.socket`. That shouldn't lead to the error I was seeing, though.

And now it looks like I can't reproduce it anymore on my own setup, great.

I'd still say that it's cleaner this way, but it looks like it might not be necessary, after all.
