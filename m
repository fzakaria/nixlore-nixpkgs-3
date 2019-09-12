From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser-bundle-bin 8.5.4 no longer available from mirrors
Date: Thu, 12 Sep 2019 16:18:07 +0000
Message-ID: <68546.c530899596@nixpkgs.nixlore.dev>
In-Reply-To: <68546@nixpkgs.nixlore.dev>
References: <68546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68546#issuecomment-530899596
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That makes sense, however feels like a pain to have packages break when no changes are made to anything in the `.nix` world.. I'd expect that with the same expressions, ideally identical build outputs would result.

True, although ultimately Nix can only provide identical outputs when the inputs are also identical, which is why we check the hashes. Normally, we take pains to ensure the inputs will be available, but in this specific case, I think it may be better to let the package break. We should ask someone at the Tor project for an opinion on that.

> Do you think it would make sense to drop the github.com repo as a mirror entirely?

Yeah, I think so.
