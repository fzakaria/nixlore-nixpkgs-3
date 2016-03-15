From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to make services wait on network to be up? (and other sequencing problems)
Date: Tue, 15 Mar 2016 21:16:22 +0000
Message-ID: <13944.c197023427@nixpkgs.nixlore.dev>
In-Reply-To: <13944@nixpkgs.nixlore.dev>
References: <13944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13944#issuecomment-197023427
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It just flat out doesn't wait for anything. Using the snippet above, with a modification, you can clearly see services starting up before the default route is set, regardless of what `network*{target,service}` you attempt to wait on.

I was told that this is a known issue in NixOS by `kmicu` on `#nixos`.
