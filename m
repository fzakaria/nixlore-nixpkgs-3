From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane: fix multifunctional devices rights conflict with cups
Date: Wed, 19 Nov 2014 16:27:46 +0000
Message-ID: <5036.c63667784@nixpkgs.nixlore.dev>
In-Reply-To: <5036@nixpkgs.nixlore.dev>
References: <5036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5036#issuecomment-63667784
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libsane` works with access rights of an end user, while `cupsd` is a daemon which runs as `cups/lp`. This can't be fixed by adding `cups` to needed group because `cupsd` internally doesn't set additional groups when dropping privileges. I have a patch which fixes that, but that would be much more intrusive than just to change ownership like that.
