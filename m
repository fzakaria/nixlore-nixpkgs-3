From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernel: nf_conntrack: table full, dropping packet
Date: Wed, 26 Jul 2017 12:34:06 +0000
Message-ID: <12987.c318039603@nixpkgs.nixlore.dev>
In-Reply-To: <12987@nixpkgs.nixlore.dev>
References: <12987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12987#issuecomment-318039603
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz That's a great idea, thanks :smile:.

My personal opinion: I would leave it as it is but we could consider adding a note (e.g. to the description of `networking.firewall.enable`). But if most other distributions are doing something different we should do that as well.

Reasons:
- This should only be a problem during a (D)DoS-Attack, which would probably overload the server anyway (just an assumption tho).
- For most use-cases (Desktop/Laptop, home server, "normal" server, etc.) this shouldn't become a problem.
- An Administrator of a very high traffic server should be aware of this and check/change the defaults. At least he can't really blame a default firewall :)
