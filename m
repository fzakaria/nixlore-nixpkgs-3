From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Add Go 1.13
Date: Fri, 20 Sep 2019 06:16:35 +0000
Message-ID: <68135.c533422821@nixpkgs.nixlore.dev>
In-Reply-To: <68135@nixpkgs.nixlore.dev>
References: <68135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68135#issuecomment-533422821
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like Go records the lookup/download time? Maybe we can mitigate that by making Go think we're at Unix epoch in `buildGoModule`?

@c00w why downgrade `conftest` if it builds fine on go 1.13? Let's fix the non-determinism instead.
