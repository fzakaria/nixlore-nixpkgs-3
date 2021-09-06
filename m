From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Invidious: init
Date: Mon, 06 Sep 2021 23:53:42 +0000
Message-ID: <67664.c913901857@nixpkgs.nixlore.dev>
In-Reply-To: <67664@nixpkgs.nixlore.dev>
References: <67664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67664#issuecomment-913901857
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I [updated this PR](https://github.com/sbruder/nixpkgs/commits/invidious) to use the latest invidious version (they no longer provide releases and encourage users to use the latest development version). It no longer segfaults on start, but still sporadically while running (though that might be fixed now).

I also removed the manual migrations, because it should now automatically do that when `check_tables` is enabled. That in turn makes it possible to avoid using `fetchgit` by also manually providing the branch, commit and version.

@Infinisil are you still interested in this?
