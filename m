From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [wip] nodejs: building and paxmarking mksnapshot in preBuild
Date: Sat, 26 Nov 2016 12:24:33 +0000
Message-ID: <20727.c263060655@nixpkgs.nixlore.dev>
In-Reply-To: <20727@nixpkgs.nixlore.dev>
References: <20727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20727#issuecomment-263060655
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gilligan, when building nodejs on a grsec/pax-enabled kernel, one of the steps builds and uses something called "mksnapshot", idk what it does, but it executes runtime-created code. PaX has a feature which prevents writable memory from being executed after program start, unless a flag is set on the binary. This patch first builds the mksnapshot binary, then sets the appropriate flag, and continues with the rest of the build.
