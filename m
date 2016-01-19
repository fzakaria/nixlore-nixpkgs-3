From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix on darwin
Date: Tue, 19 Jan 2016 22:57:12 +0000
Message-ID: <11798.c173015127@nixpkgs.nixlore.dev>
In-Reply-To: <11798@nixpkgs.nixlore.dev>
References: <11798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11798#issuecomment-173015127
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally got this working. The last holdup was that `cc-wrapper.sh` also calls `grep` which we should have been ensuring was the `grep` from nix.

I've only built this on darwin so far (and that was before the last rebase, so I'll build again tonight), so other stdenvs likely need adjustment to satisfy the explicit `gnugrep` dependency. Does this approach seem okay to folks?
