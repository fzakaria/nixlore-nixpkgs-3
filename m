From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ammonite "exec" format issue on fish
Date: Tue, 10 Sep 2019 19:29:12 +0000
Message-ID: <68151.c530085171@nixpkgs.nixlore.dev>
In-Reply-To: <68151@nixpkgs.nixlore.dev>
References: <68151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68151#issuecomment-530085171
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`amm` is a shell script without a shebang. The behavior of `exec(3)` in this case if to execute `/bin/sh amm`. Apparently fish does otherwise. Looks like it is a deficiency in fish.
