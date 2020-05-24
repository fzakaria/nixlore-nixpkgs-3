From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: build with cryptsetup support, add cryptsetup generators
Date: Sun, 24 May 2020 00:56:15 +0000
Message-ID: <66856.c633161044@nixpkgs.nixlore.dev>
In-Reply-To: <66856@nixpkgs.nixlore.dev>
References: <66856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66856#issuecomment-633161044
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just noticed that there's a bunch of overlap between this and my lvm2 PR at #88565

Yeah, these are very connected :-) Cool there's actually people using lvm with systemd generators :-) 

> Should I rebase on top of this?

That would be appreciated. I can also cherry-pick in your commits into here later, so we can merge things at once, as this finishes the whole generator story, by removing ` systemd_with_lvm2`.

Can you also extend the installer tests with something making use of the lvm generators, probing for `lvm2-activation-*.service` units actually generated, and executed successfully?
