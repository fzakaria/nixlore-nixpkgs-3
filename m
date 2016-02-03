From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udev service: restart on rules change
Date: Wed, 03 Feb 2016 13:30:59 +0000
Message-ID: <12797.c179231627@nixpkgs.nixlore.dev>
In-Reply-To: <12797@nixpkgs.nixlore.dev>
References: <12797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12797#issuecomment-179231627
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've gone through few ideas in head -- we can either parse whole units with overrides into maps which can be tested for equality in `switch-to-configuration.pl` or we can store reload triggers in some other place instead of units and compare them separately. If we go with first, we should also ensure that the equality is correct (i.e. that we parse unit files correctly), but it seems more "right" solution to me.

Anyway, I don't have necessary Perl knowledge to look into that...
