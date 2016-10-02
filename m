From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: Don't set argv[0]
Date: Sun, 02 Oct 2016 03:42:22 +0000
Message-ID: <19140.c250951818@nixpkgs.nixlore.dev>
In-Reply-To: <19140@nixpkgs.nixlore.dev>
References: <19140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19140#issuecomment-250951818
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm playing factorio with a couple other folks, and the way we've settled on distributing the mod-set is to pass a tarball around.

But also, if you install factorio with nix-env, you don't get any mods by default. I'd like the in-game mod installation and upgrade functionality to.. function.

Honestly, I don't think this is a hack. It's the default use of makeWrapper, where it overrides argv[0] which is the hack, as it breaks re-execution for the apparent sole purpose of maintaining aesthetics.
