From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql: fix replication tests
Date: Fri, 22 Jul 2016 19:51:49 +0000
Message-ID: <17174.c234639810@nixpkgs.nixlore.dev>
In-Reply-To: <17174@nixpkgs.nixlore.dev>
References: <17174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17174#issuecomment-234639810
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc I had similar results, in that, on my i7 MBP, it failed to start up in time. When I reran it on my desktop, it finished successfully. 

The big thing I noticed was that it took 13 seconds just to start systemd, https://gist.github.com/grahamc/ce215d595cf1009904ff898a7e0ea464#file-gistfile1-txt-L326 and thats a really long time. I verified it took that long on my laptop as well. On the desktop (its an i7-3730k with an ssd), systemd launched at the 2.25 second mark.  So. Hrm. Weird.
