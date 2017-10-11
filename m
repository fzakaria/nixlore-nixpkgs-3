From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling IBus doesn't put ibus-setup in $PATH
Date: Wed, 11 Oct 2017 10:36:24 +0000
Message-ID: <30265.c335768590@nixpkgs.nixlore.dev>
In-Reply-To: <30265@nixpkgs.nixlore.dev>
References: <30265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30265#issuecomment-335768590
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ibus-setup` causes a runtime dependency on `python3.buildEnv`, which is not acceptable for closure size reasons (it pulls in a lot of .dev paths).

I personally don't care about ibus (don't even know what it does), but `plasma-desktop` pulls it in. Maybe that dependency could be disabled by default.
