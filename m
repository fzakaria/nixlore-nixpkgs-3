From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] icon-lang: fix build
Date: Fri, 21 Feb 2020 11:38:53 +0000
Message-ID: <80714.c589618292@nixpkgs.nixlore.dev>
In-Reply-To: <80714@nixpkgs.nixlore.dev>
References: <80714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80714#issuecomment-589618292
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build icon-lang noweb

I have no idea what's the difference with noweb, but that seems to work. noweb was broken by https://github.com/NixOS/nixpkgs/commit/65395a7105feac9eb4a2ddf7915607e24b19f71e, and I'm not sure if putting `install-man` on `installTargets` is the right fix. Originally, `installTargets` was a string, and that works, but I don't think it should be changed back into a string.
