From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] privoxy: upstart to systemd conversion, actions file editing
Date: Tue, 22 Jul 2014 22:41:50 +0000
Message-ID: <3344.c49811450@nixpkgs.nixlore.dev>
In-Reply-To: <3344@nixpkgs.nixlore.dev>
References: <3344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3344#issuecomment-49811450
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, now the the user has option of specifying configurations relative to the privoxy /etc in the store or they may give an absolute path to a file of their own (or a builtins.toFile..).

The default loads the upstream filter configuration, consistent with what would be expected.

Replaced types.string, uppercased description, and I've removed the home directory for the privoxy user and dropped the log dir. I couldn't find any logs coming from privoxy. Maybe when it stays in the foreground it doesn't log to file anymore.
