From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] UNTESTED / possibly a bad idea: nixos/tinc: Don't generate an ed25519 key if an RSA key is already prese...
Date: Wed, 11 Feb 2015 05:25:34 +0000
Message-ID: <6297.c73835849@nixpkgs.nixlore.dev>
In-Reply-To: <6297@nixpkgs.nixlore.dev>
References: <6297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6297#issuecomment-73835849
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that with tinc_pre, it has ExperimentalProtocol = yes | no (yes). This requires ed25519 keys to be present for all of the hosts. I assume if there is no ed25519 private key it must disable this behavior?
