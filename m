From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/=E2=80=A6/swap.nix:_don't_create_a_LUKS_h?= =?utf-8?q?eader_for_randomEncryption?=
Date: Wed, 26 Jul 2017 05:25:49 +0000
Message-ID: <27188.c317951347@nixpkgs.nixlore.dev>
In-Reply-To: <27188@nixpkgs.nixlore.dev>
References: <27188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27188#issuecomment-317951347
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc I'm totally in to merge this ASAP. I just wanted to note that #25999 would be nice too (and it does not break config), because it enables me and others to change the cipher for swap to something more performant which is a great benefit especially on low-end hardware (without AES-NI). I'm speaking of 20 MB/s with the default `aes-xts-plain64` vs. 50 MB/s with `serpent-xts-plain64` on my Intel Atom Netbook. And you know, faster swap makes life much less painful.
