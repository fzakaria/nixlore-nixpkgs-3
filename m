From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-whatsapp: 2019-02-24 -> 2019-07-04
Date: Fri, 12 Jul 2019 16:18:37 +0000
Message-ID: <62911.c510946589@nixpkgs.nixlore.dev>
In-Reply-To: <62911@nixpkgs.nixlore.dev>
References: <62911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62911#issuecomment-510946589
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, after thinking a little bit about this, I guess that merging and backporting this for now is fine due to the following reasons:
* The current version in master (2019-02-24) is not compatible anymore with matrix-synapse 0.99.5 (the version I'm currently using in production) and matrix-synapse 1.x (which was the original reason why I filed this PR)
* It seems as WhatsApp Web changed some parts in their API as I had a hard time connecting (and recreating the login) last week (before I updated the commit). The current `mautrix-whatsapp` version appears to work fine as they've bumped to a new go-whatsapp version: https://github.com/tulir/mautrix-whatsapp/commit/45e60c2510b5b1d4ecaf69a86b8fb6b4e0b93a1e

Unfortunately there's still a pending issue with buffer overflows (that occurred to me twice in June and could be fixed with a restart, since the last bump on this branch I didn't encounter that problem enymore): https://github.com/tulir/mautrix-whatsapp/issues/74

Despite this issue I decided to merge this now as this fixes several problems in the bridge and is therefore a step towards the proper direction. As I depend on WhatsApp pretty much at the moment it's pretty likely that I'll notice in case further problems arise and I'd do my best to work around this then :) 

Regarding the go2nix resolve problems (the reason why I had to manually patch `deps.nix`): I'm not entirely sure what's the actual cause for this, when I have more time, I'll do some more debugging (and probably we can use a different approach which actually supports `replace` expressions).
