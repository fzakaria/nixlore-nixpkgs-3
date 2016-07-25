From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkForce on environment.etc.*.source is broken
Date: Mon, 25 Jul 2016 17:49:52 +0000
Message-ID: <17237.c235029098@nixpkgs.nixlore.dev>
In-Reply-To: <17237@nixpkgs.nixlore.dev>
References: <17237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17237#issuecomment-235029098
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually, I take that back. It still doesn't work, even when I'm careful to have both versions using `source` or both versions using `text`. I suspect it might be because `environment.etc` is a list, rather than an attribute set - so `{ source = "foo"; text = "bar"; }` can be a neighboring element of `{ source = "foo"; text = "baz"; }`
