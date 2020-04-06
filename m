From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea: make use of declarative features where applicable
Date: Mon, 06 Apr 2020 02:14:38 +0000
Message-ID: <61923.c609531363@nixpkgs.nixlore.dev>
In-Reply-To: <61923@nixpkgs.nixlore.dev>
References: <61923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61923#issuecomment-609531363
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse For now, I resolved this by using an old version of the module. Which is hardly an acceptable long-term solution.

I'm using the local database (postgresql) because gitea's system user is different from its database user. The system user is `git` (to maintain the familiar format of Git URLs which start with `git@`), and the database user is `gitea` (because the database's purpose and structure is specific to gitea, it's not about git in general).

I don't know what other details I can provide. My problem is simple: the configuration that worked before is (as of release 19.09) not accepted by NixOS anymore.
