From: "aaa2ppp" <aaa2ppp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: fix proxy payload decryption
Date: Sat, 19 Dec 2026 15:51:12 +0000
Message-ID: <566311.c7870006998@nixpkgs.nixlore.dev>
In-Reply-To: <566311@nixpkgs.nixlore.dev>
References: <566311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566311#issuecomment-7870006998
X-GitHub-Login: aaa2ppp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm this fixes `Error 1103 - Timeout to API` on `amnezia-vpn` `5.0.3.0` (`x86_64-linux`).

Tested locally with an active Amnezia Premium subscription on NixOS - trimming the trailing newline from `dev_agw_public_key` and `prod_agw_public_key` resolves the payload decryption issue and restores connection.

@sund3RRR friendly ping for review, as this is a tiny fix that unblocks Amnezia Premium users on NixOS.
