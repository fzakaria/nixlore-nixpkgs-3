From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpfpm: allow configuring PHP package per-pool
Date: Fri, 26 Oct 2018 13:44:46 +0000
Message-ID: <41440.c433412518@nixpkgs.nixlore.dev>
In-Reply-To: <41440@nixpkgs.nixlore.dev>
References: <41440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41440#issuecomment-433412518
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I finally realized what's wrong with this: the `poolConfigs` attribute is used directly in places, and it's a literal string.o

To fix it, I'll combine it in a separate attribute, so it can stay a string.
