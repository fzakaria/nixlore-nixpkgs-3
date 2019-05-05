From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Warn on deprecated /var/run in shell paths
Date: Sun, 05 May 2019 20:20:43 +0000
Message-ID: <60996.c489460086@nixpkgs.nixlore.dev>
In-Reply-To: <60996@nixpkgs.nixlore.dev>
References: <60996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60996#issuecomment-489460086
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From tests here it does not lock you out from ssh. But it does indeed tamper with services that look in /etc/shell to test for normal vs systems users, like gdm via accounts-daemon, or ftp servers apparently[[1]].

I discovered the issue with gdm that suddenly had no user to show in the users selection dropdown. All were considered system users for their shells were not in /etc/shells.

[1]:https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=419132
