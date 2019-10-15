From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/digital-ocean-image: init (rebase)
Date: Tue, 15 Oct 2019 15:55:19 +0000
Message-ID: <66978.c542282799@nixpkgs.nixlore.dev>
In-Reply-To: <66978@nixpkgs.nixlore.dev>
References: <66978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66978#issuecomment-542282799
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, fair, it's easy enough to add `networking.interfaces.ens3.useDHCP = true;` to your own config and making any changes for it right now seems out of scope of this PR. So what's left outstanding here, if anything?

(also I'm at least not confident enough in including a change like that without going with a more flexible `[Match]` block because I do not trust the "predictable" names if some other config or DO can subtly change things)

EDIT: just pushed a rebase because the last time I did so master was broken
