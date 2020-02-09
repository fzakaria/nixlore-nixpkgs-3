From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Sun, 09 Feb 2020 16:22:45 +0000
Message-ID: <79370.c583864233@nixpkgs.nixlore.dev>
In-Reply-To: <79370@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#issuecomment-583864233
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it make sense to do the filtering in `filterDtbs`? Something like:

Not sure if that would be an improvement - often you want to patch only few files but preserve the rest, `filterDTBs` is good for saving some CPU time or if you only need `DTB`s for one specific board and don't care about the rest. I'm not a big fan of duplicating `compatible` + another filter which is why I've scraped that attempt - the implementation was also becoming too complicated compared to current state.
