From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/i3wm: fix terminal title (test is broken on master)
Date: Sun, 09 Dec 2018 18:43:50 +0000
Message-ID: <51792.c445561024@nixpkgs.nixlore.dev>
In-Reply-To: <51792@nixpkgs.nixlore.dev>
References: <51792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51792#issuecomment-445561024
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well it's a bit weird that changing the bash title would break desktop manager tests :laughing: Would be nice getting it decoupled in the long run. Perhaps getting bash to use a predictable title in the tests would be good?

Took a look at the other waitForWindow tests and [`xfce`](https://hydra.nixos.org/build/85712216/download/1/screen.png) and `plasma` should be fine, they both contain the correct strings. The `gnome3-gdm` test will be fixed by #44497 so I'd prefer not making a merge conflict for no reason.
