From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tor: fix systemd service
Date: Mon, 11 Jun 2018 23:00:04 +0000
Message-ID: <41852.c396413138@nixpkgs.nixlore.dev>
In-Reply-To: <41852@nixpkgs.nixlore.dev>
References: <41852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41852#issuecomment-396413138
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> possible?

Probably not, unless you are willing to patch systemd. AFAICS, according to systemd.service(5) and other mentioned manuals, systemd provides no options for specifying file modes for those directories and this patchset sets different modes for different purposes (it makes total sense to hide tor state and onion private keys from prying eyes).

It also has an advantages of being simple, of using standard tools only, and hence of being easily portable between init systems unlike those systemd-specific options (NixOS doesn't care about that latter point, but still).
