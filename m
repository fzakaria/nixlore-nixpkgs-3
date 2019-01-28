From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gajim: 1.0.3 -> 1.1.2
Date: Mon, 28 Jan 2019 16:30:20 +0000
Message-ID: <54817.c458201669@nixpkgs.nixlore.dev>
In-Reply-To: <54817@nixpkgs.nixlore.dev>
References: <54817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54817#issuecomment-458201669
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A `disabled = !isPy3k` is missing.

I think that's only really useful if Gajim would be part of `pythonPackages`, which it is not and wouldn't actually make a lot of sense. So if I'm not missing something, it would only matter if you use `gajim.override` with say. Python 2.x.

Nevertheless, the module needs a bit of cleanup anyway, for example right now it uses both Python 2.x and Python 3.x dependencies (eg. due to that Jingle support has been broken since ages). I'm time-constrained right now however, so I only did minor cleanups with this PR.
