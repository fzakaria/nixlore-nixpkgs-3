From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nm-applet: not working in taffybar
Date: Tue, 07 Aug 2018 21:05:28 +0000
Message-ID: <43836.c411202303@nixpkgs.nixlore.dev>
In-Reply-To: <43836@nixpkgs.nixlore.dev>
References: <43836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43836#issuecomment-411202303
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a solution: Some combination of `desktopManager.gnome3.enable = true`, plus making sure that I start an instance of `status-notifier-watcher` *before* taffybar goes looking for it.  I was trying to start taffybar and the sni watcher daemon as systemd user units, and despite my best efforts they were coming up in the wrong order.
