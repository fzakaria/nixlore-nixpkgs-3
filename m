From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/openssh: default to post-quantum key exchange and ECDSA host keys
Date: Sun, 20 Dec 2026 21:13:35 +0000
Message-ID: <602306.c7894662730@nixpkgs.nixlore.dev>
In-Reply-To: <602306@nixpkgs.nixlore.dev>
References: <602306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602306#issuecomment-7894662730
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220211335.TT5GZHIJijkQpGXb42W-2DjUIhTDyzxAdWNAWKiGUEE@z>

IMO, 256 bits is too small for a long-lived asymmetric key, and always has been. 

One thought I had was to drop all the ed25519-based host keys when this comment hits stable OpenSSH: https://github.com/NixOS/nixpkgs/pull/602306#discussion_r4913158344 so we don't end up generating a throwaway host key for people and can cleanly ditch all the 256-bit ECDSA.
