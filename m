From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xmage: init at 1.4.42V6
Date: Sun, 30 Aug 2020 20:39:50 +0000
Message-ID: <82655.c683467974@nixpkgs.nixlore.dev>
In-Reply-To: <82655@nixpkgs.nixlore.dev>
References: <82655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82655#issuecomment-683467974
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The xmage script added during the build doesn't work, because xmage tries to write to its installation directory (card images downloaded from the internet are stored alongside the installed plugins). I dug some into xmage but it seems it's fairly deeply hardcoded to write to the same directories it reads plugins from. I opened https://github.com/magefree/mage/issues/7025 about this upstream.
