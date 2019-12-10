From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gts: propagate glib
Date: Tue, 10 Dec 2019 21:21:16 +0000
Message-ID: <68084.c564263976@nixpkgs.nixlore.dev>
In-Reply-To: <68084@nixpkgs.nixlore.dev>
References: <68084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68084#issuecomment-564263976
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I enabled multiple outputs and it looks like that does what is needed automatically without any closure size issues. `gts.dev` now propagates `glib.dev`.

I had to add `autoreconfHook` because the included `configure` script is too old to understand `--docdir`.
