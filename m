From: "michas2" <michas2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stage 1 boot script does not recognize existing init
Date: Wed, 31 Oct 2018 15:29:40 +0000
Message-ID: <49519.c434732281@nixpkgs.nixlore.dev>
In-Reply-To: <49519@nixpkgs.nixlore.dev>
References: <49519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49519#issuecomment-434732281
X-GitHub-Login: michas2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the negation is kind of negated, so no need for De Morgan. ;)
We get an error if the test fails, so everything is fine if the test succeeds.

The test succeeds if either `-e "$targetRoot/$stage2Init"` is true or `! -L "$targetRoot/$stage2Init"` is true, i.e. if init "exists" or it is *not* a symlink.
A "broken" link (absolutely pointing to `/nix`) counts as "not existing".

Therefore the first test fails and the second fails, too, because it is a symlink, i.e. not not a symlink. ;) 

It's probably good to avoid such confusing code.

> This should be, as far as I understand it, "fail if it doesn't exist and it's not a link", or in
> other words "succeed if it exists or it's a link".

Exactly. So removing the exclamation mark in the middle should make it do the right thing.
(Splitting like in your commit of course sound perfectly fine, too.)

(Interestingly a "normal" installation creates a cmdline pointing to the actual init, while `switch-to-configuration` points to a symlink pointing to init.)
