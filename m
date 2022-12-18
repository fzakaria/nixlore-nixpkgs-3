From: "sgraf812" <sgraf812@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager-wait-online.service is broken
Date: Sun, 18 Dec 2022 17:48:24 +0000
Message-ID: <59603.c1356844284@nixpkgs.nixlore.dev>
In-Reply-To: <59603@nixpkgs.nixlore.dev>
References: <59603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59603#issuecomment-1356844284
X-GitHub-Login: sgraf812
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think since about 22.11 my accidental fix in https://github.com/NixOS/nixpkgs/issues/59603#issuecomment-1242785385 doesn't work anymore. `systemd.services.NetworkManager-wait-online.enable = false` as suggested in https://github.com/NixOS/nixpkgs/issues/59603#issuecomment-1304869994 does work around the bug, though it's probably not a satisying solution either. Perhaps it helps until https://github.com/NixOS/nixpkgs/issues/180175 is fixed, which appears to be caused upstream in systemd. I'll continue discussion over there as it seems like the more appropriate place compared to a closed issue.
