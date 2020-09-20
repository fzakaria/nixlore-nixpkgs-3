From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prometheus: Split options listenAddress and port
Date: Sun, 20 Sep 2020 21:29:07 +0000
Message-ID: <87700.c695838865@nixpkgs.nixlore.dev>
In-Reply-To: <87700@nixpkgs.nixlore.dev>
References: <87700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87700#issuecomment-695838865
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh damn, I’m so sorry :/. _Why do IP addresses have to be so complicated..._

I think something like this would to the trick: `"(.*\\..*|.*\\]):(.*)"` – either something with a dot in it (an IPv4 address) or something ending in `]` (an IPv6 address) followed by a colon and a port number.
