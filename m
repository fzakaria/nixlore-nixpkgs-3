From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add per-user services
Date: Tue, 27 Aug 2019 12:07:27 +0000
Message-ID: <26128.c525271326@nixpkgs.nixlore.dev>
In-Reply-To: <26128@nixpkgs.nixlore.dev>
References: <26128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26128#issuecomment-525271326
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my research this is not feasible to do with NixOS because per-user units are placed in that user's home directory. A tool like home-manager can do this.
The way to go with only NixOS is to create the unit file via the `systemd.user` option (which enables it for all user daemons) and add an appropriate `ConditionUser` field to limit execution to the intended user
