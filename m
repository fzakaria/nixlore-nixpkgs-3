From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuntox: init at 0.0.8
Date: Sun, 24 Dec 2017 08:34:51 +0000
Message-ID: <32823.c353772528@nixpkgs.nixlore.dev>
In-Reply-To: <32823@nixpkgs.nixlore.dev>
References: <32823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32823#issuecomment-353772528
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej useSandbox prevents the preStart script from creating/modifying/(accessing?) /var (edit: well, i'm not 100% sure that's the reason why it fails)

Just enable that option and set `tuntox.server.enable = true` and it should give that error in the journal (`journalctl -b -u tuntox`)
