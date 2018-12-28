From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix hostapd's place in systemd dependency tree.
Date: Fri, 28 Dec 2018 23:27:12 +0000
Message-ID: <45464.c450442717@nixpkgs.nixlore.dev>
In-Reply-To: <45464@nixpkgs.nixlore.dev>
References: <45464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45464#issuecomment-450442717
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke hostapd when using systemd-networkd, because `network-link-${cfg.interface}.service` does not exist, so the hostapd never starts.
