From: "thatsmydoing" <thatsmydoing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firejail: local profile handling fixed
Date: Thu, 26 Mar 2020 12:56:29 +0000
Message-ID: <77524.c604415385@nixpkgs.nixlore.dev>
In-Reply-To: <77524@nixpkgs.nixlore.dev>
References: <77524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77524#issuecomment-604415385
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the firejail code, https://github.com/netblue30/firejail/blob/e4cb6b42743ad18bd11d07fd32b51e8576239318/src/firejail/profile.c#L68-L83

It only looks in either `SYSCONFDIR`, which in this case is the nix store, and the user configuration `~/.config/firejail` directories. So to preserve the original behavior of supporting both `/etc/firejail` and `~/.config/firejail`, it would be necessary to either patch the code or symlink the main files into `/etc`
