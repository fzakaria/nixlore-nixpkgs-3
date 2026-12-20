From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/openssh: default to post-quantum key exchange and ECDSA host keys
Date: Sun, 20 Dec 2026 14:55:51 +0000
Message-ID: <602306.r6430818770@nixpkgs.nixlore.dev>
In-Reply-To: <602306@nixpkgs.nixlore.dev>
References: <602306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602306#pullrequestreview-6430818770
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220145551.a7reMrmlvQl-SrZTSf5idQw9jMz5hXDeznYgqMW80OM@z>

Approved.

Looks sensible to me.

Personally, I think it's worth considering to backport the restriction of Kex algorithms to 26.11 actually, that'd address the most prominent concern of harvest-now-decrypt-later. Whereas the host-key change is likely to have too much fallout given it's a relatively common practice to encrypt machine secrets against the hostkey.

Only nit-pick I'd have is, please remove `MT-17429` from the commit-messages, doesn't make sense ot have internal issue tracker refs in nixpkgs commits :)

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
