From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: Set IPFS_PATH globally when daemon is enabled
Date: Tue, 24 Jan 2017 17:55:38 +0000
Message-ID: <21992.c274882827@nixpkgs.nixlore.dev>
In-Reply-To: <21992@nixpkgs.nixlore.dev>
References: <21992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21992#issuecomment-274882827
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll have to check, but I think I was able to add files as well.

The situation I'm trying to avoid is, basically:
<User> I set services.ipfs.enable=true, but ipfs doesn't work unless I *disable* it. WTF?

...that is to say, at the moment, enabling the daemon is worse than useless. It takes over IPFS' desired ports, but the daemon isn't accessible unless you explicitly ask for it; a level of understanding that the average user won't have.

From reading the IPFS design docs, it also seems like the intention is to have a single system-wide daemon rather than per-user daemons. (Which won't work, because ports aren't scoped per-user.)
