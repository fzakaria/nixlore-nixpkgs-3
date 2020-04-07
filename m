From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea: make use of declarative features where applicable
Date: Tue, 07 Apr 2020 12:06:10 +0000
Message-ID: <61923.c610347783@nixpkgs.nixlore.dev>
In-Reply-To: <61923@nixpkgs.nixlore.dev>
References: <61923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61923#issuecomment-610347783
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pvgoran it actually made sense to aggregate this logic into the database-specific nixos module by then. Looking at the diff from #84146, it'll be made more explicit in the gitea module: https://github.com/NixOS/nixpkgs/pull/84146/files#diff-ca28bfecf4338f2def6526c29a1ddc36R299.

Adding all the new options, and only adding them for gitea (and for every other module using some sort of databases) probably isn't desirable. If your initial concern was not having to amend config, adding these won't help. I propose to provide a "somewhat good default" for most users, and if you deviate from the default config, you're expected to do the setup by yourself. This descreases the possibilities for pitfalls considerably.
