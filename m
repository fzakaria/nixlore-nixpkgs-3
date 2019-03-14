From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make wrapGAppsHook & co. idempotent
Date: Thu, 14 Mar 2019 20:29:23 +0000
Message-ID: <57638.c473048440@nixpkgs.nixlore.dev>
In-Reply-To: <57638@nixpkgs.nixlore.dev>
References: <57638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57638#issuecomment-473048440
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, might there's places that adds the variables through `gappWrapperArgs` (eg. `find_gio_modules()`), so makeWrapper is perhaps better.

That could also solve prioritization by pruning the prefix and suffix by themselves.
