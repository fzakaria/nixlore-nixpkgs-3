From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 11.9.0 -> 11.9.2
Date: Wed, 17 Apr 2019 20:35:24 +0000
Message-ID: <59768.c484251036@nixpkgs.nixlore.dev>
In-Reply-To: <59768@nixpkgs.nixlore.dev>
References: <59768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59768#issuecomment-484251036
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bachp Unfortunately, there are at least two reasons why the automated update fails for this package: One, the file contains multiple fetchers, and it is not smart enough to handle more than one. Two, it skips any package using `buildGoPackage` because it doesn't know how to update Go dependency files.
