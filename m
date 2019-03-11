From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon not working
Date: Mon, 11 Mar 2019 05:00:15 +0000
Message-ID: <57327.c471404943@nixpkgs.nixlore.dev>
In-Reply-To: <57327@nixpkgs.nixlore.dev>
References: <57327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57327#issuecomment-471404943
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like lightdm _really_ prefers the last used session stored in `~/.dmrc`, choosing it even if it doesn't exist (and dosen't bother invalidating it either when things fails).

Remove `~/.dmrc` and start up pantheon again, that should make it work (at least it ran without any problems in a VM after I cleared out an old dmrc).
