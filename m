From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 7.4.2 -> 8.0.5
Date: Fri, 23 Oct 2015 13:41:57 +0000
Message-ID: <10535.c150575928@nixpkgs.nixlore.dev>
In-Reply-To: <10535@nixpkgs.nixlore.dev>
References: <10535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10535#issuecomment-150575928
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit should run the database migrations automatically upon starting gitlab now. I suppose that's enough (seems to be, looking at the update guides), but since I don't have a gitlab to migrate, I'm not sure, and since I can't easily install an older version, it ain't really possible for me to test it.

I found out the gitlab_shell_secret file is recreated each time the gitlab service is started, so that's not an issue, the binary secret will be changed to an ascii one automatically upon upgrading.
