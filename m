From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starting postgresql demands that `/run/postgresql` exists
Date: Thu, 02 Apr 2020 21:33:51 +0000
Message-ID: <83770.c608102186@nixpkgs.nixlore.dev>
In-Reply-To: <83770@nixpkgs.nixlore.dev>
References: <83770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83770#issuecomment-608102186
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We now officially deviate from official PostgreSQL recommendations to use /tmp as a default socket directory.

One note here: I think I'd call it "default" rather than "recommendation", since as far as I could see even upstream doesn't in anyway *recommend* to use `/tmp`. The only hint I've found regarding this was rather the opposite, where they recommend using a different directory to [prevent server spoofing](https://www.postgresql.org/docs/current/preventing-server-spoofing.html).
