From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow nat to leverage the firewall unit if available
Date: Tue, 16 Sep 2014 08:48:26 +0000
Message-ID: <4111.c55713455@nixpkgs.nixlore.dev>
In-Reply-To: <4111@nixpkgs.nixlore.dev>
References: <4111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4111#issuecomment-55713455
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, PRs are nice even when you immediately pull them. I saw the email and came here.

Post-merge :+1: :grinning: 

One thing though - I notice that this completely flushes the nat table, instead of using its own chain like the regular firewall does. This is what it did before, but it would be nice if the rules were in their own chain so e.g. Docker and friends don't get their firewall rules deleted by this.
