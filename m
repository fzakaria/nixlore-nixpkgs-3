From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvm-manpages broken?
Date: Tue, 18 Sep 2018 19:47:01 +0000
Message-ID: <46854.c422525818@nixpkgs.nixlore.dev>
In-Reply-To: <46854@nixpkgs.nixlore.dev>
References: <46854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46854#issuecomment-422525818
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like some attributes (postPatch and postInstall) refer to `$lib` output that doesn't exist for the manpage-only variant, I'll submit a PR fixing this in a few.
