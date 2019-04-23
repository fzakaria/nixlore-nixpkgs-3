From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL certificates: figure out how libs/apps find them by default
Date: Tue, 23 Apr 2019 15:29:51 +0000
Message-ID: <8247.c485853789@nixpkgs.nixlore.dev>
In-Reply-To: <8247@nixpkgs.nixlore.dev>
References: <8247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8247#issuecomment-485853789
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have looked into all this just recently, and I have prepared a write up, that I was going to post as a separate issue/RFC to start the discussion, but let me post it here:
https://www.notion.so/serokell/Trust-Stores-4e10e6f0ef1e4447afad745a688b3b72

tldr; switching everything to `p11-kit` is very likely the right thing to do (and it works on macOS), instead of patching `openssl`, `gnutls`, ... individually, we can patch `p11-kit` directly and make sure everyone else goes through it.
