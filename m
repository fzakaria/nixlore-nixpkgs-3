From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkForce on environment.etc.*.source is broken
Date: Sun, 24 Jul 2016 17:39:14 +0000
Message-ID: <17237.c234790678@nixpkgs.nixlore.dev>
In-Reply-To: <17237@nixpkgs.nixlore.dev>
References: <17237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17237#issuecomment-234790678
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That `.source` vs. `.text` stuff in general behaves in a fairly counterintuitive manner, since overriding one with the other doesn't really work. It seems like it might be worth giving the module system first-class knowledge of "synonymous options" so it can treat overrides/ordering of the two as a unit.
