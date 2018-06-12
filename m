From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex: use buildFHSUserEnv
Date: Tue, 12 Jun 2018 01:37:07 +0000
Message-ID: <38767.c396437977@nixpkgs.nixlore.dev>
In-Reply-To: <38767@nixpkgs.nixlore.dev>
References: <38767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38767#issuecomment-396437977
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this PR applied, if I run `ExecStartPre` and then `ExecStart`, the server seems to startup, but it doesn't have access to the existing data, as its running me through a first time install. Maybe this is due to me executing the commands one after another in a regular shell, rather than how systemd runs them.

Either way, I'm not sure how to proceed debugging the systemd unit that is emitted for plex to get it to start properly.
