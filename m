From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC] libssl abstraction, default to libressl instead of openssl
Date: Sun, 13 Dec 2015 13:30:16 +0000
Message-ID: <10468.c164258663@nixpkgs.nixlore.dev>
In-Reply-To: <10468@nixpkgs.nixlore.dev>
References: <10468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10468#issuecomment-164258663
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have stopped using this ourselves and changed to an approach overriding `openssl` with `libressl_2_3` with the help of #11673 and #11653.

Then one can either set `openssl_1_0_1` explicitly on packages that need ABI compatibility or patching software that relies on obsolete libssl code (#11674)
