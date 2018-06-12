From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tor: fix systemd service
Date: Tue, 12 Jun 2018 20:47:39 +0000
Message-ID: <41852.c396728390@nixpkgs.nixlore.dev>
In-Reply-To: <41852@nixpkgs.nixlore.dev>
References: <41852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41852#issuecomment-396728390
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the separate service thing works that seems fine to me ... Depending on how tor does its privsep, it *may* even be preferrable to let it do its thing anyway.

An alternative is to set `User`, `RuntimeDirectory`, `StateDirectory` and use `StateDirectoryMode` to restrict visibility into that dir. Or use tmpfiles or something.
