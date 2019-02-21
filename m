From: "eonpatapon" <eonpatapon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus: support v2
Date: Thu, 21 Feb 2019 11:41:30 +0000
Message-ID: <56037.c465968977@nixpkgs.nixlore.dev>
In-Reply-To: <56037@nixpkgs.nixlore.dev>
References: <56037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56037#issuecomment-465968977
X-GitHub-Login: eonpatapon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also agree that we shouldn't drop prometheus 1.x out of the blue. Existing configuration should continue to work.

My proposal was to have a working module for v1 or v2 but not both at the same time. Then v1 support could be droped after some deprecation period. This is enough for me but it looks like some people want to be able to run v1 and v2 in // to keep the old history, or to be able to scrape it in the new instance.

In this case I don't think there is any other choice than to provide 2 different modules, with different state path etc... like it was done on the other PR.

In either case we agree on I can work on it.
