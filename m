From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd service: order before network target
Date: Mon, 06 Aug 2018 23:17:23 +0000
Message-ID: <44524.c410882510@nixpkgs.nixlore.dev>
In-Reply-To: <44524@nixpkgs.nixlore.dev>
References: <44524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44524#issuecomment-410882510
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So regarding `cloud-init.service`: Even if this PR may fix things inadvertently, the unit should still be ordered after `network-online.target` instead of `network.target` because it breaks if networking is no fully working yet and will break with networkd.
