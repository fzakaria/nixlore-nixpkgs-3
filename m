From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing to build gnutls: bind: Address already in use
Date: Thu, 20 Mar 2014 16:40:33 +0000
Message-ID: <1989.c38190372@nixpkgs.nixlore.dev>
In-Reply-To: <1989@nixpkgs.nixlore.dev>
References: <1989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1989#issuecomment-38190372
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I noticed it, but I'm unsure what to do. One of the later maintenance updates caused this. One can track it on http://hydra.nixos.org/job/nixpkgs/trunk/libchop.x86_64-linux

The problem is that these updates contained security fixes. I think we might disable the tests and expedite migration to 3.2. I see just libchop, rtmpdump, weechat; @the-kenny reported that weechat is no good with 3.2.

On release-13.10, 3.1 is the default gnutls, so I had disabled the tests there some time ago already.
