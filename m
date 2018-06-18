From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] multiple-outputs: always build static libraries
Date: Mon, 18 Jun 2018 18:04:34 +0000
Message-ID: <41935.c398143595@nixpkgs.nixlore.dev>
In-Reply-To: <41935@nixpkgs.nixlore.dev>
References: <41935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41935#issuecomment-398143595
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had thought about this years ago, but I concluded that it will be better to do these as separate derivations and e.g. standardize something like `myLibrary.override { static = true; }` (though we'd probably need some kind of "deep" or half-automatic override).

There are a few reasons.  One is that IIRC often you need to compile the objects twice anyway, due to using different flags, e.g. if you want static I gather you often don't want position-independent code (to prefer performance over some security advantages) &ndash; so you don't really save much CPU time by building them at once.  And there are some technical problems, like you need to propagate a different set of dependencies, and also this horrible trouble: https://github.com/NixOS/nixpkgs/issues/12085
