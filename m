From: "utsl42" <utsl42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc with musl target
Date: Mon, 30 Nov 2020 18:06:18 +0000
Message-ID: <71195.c735949433@nixpkgs.nixlore.dev>
In-Reply-To: <71195@nixpkgs.nixlore.dev>
References: <71195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71195#issuecomment-735949433
X-GitHub-Login: utsl42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would rather not pin to 1.45. You're on the right track I think, using `lld` instead of `gold`. I've fixed one bug with `gold` in https://github.com/NixOS/nixpkgs/pull/101666, but I don't think that's the only thing wrong with it. At this point, my suggestion is to disable it entirely for Musl.
