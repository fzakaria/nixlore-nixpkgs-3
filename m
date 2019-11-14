From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elogind: 239.5 -> 241.3
Date: Thu, 14 Nov 2019 03:53:17 +0000
Message-ID: <73376.c553712992@nixpkgs.nixlore.dev>
In-Reply-To: <73376@nixpkgs.nixlore.dev>
References: <73376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73376#issuecomment-553712992
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why does ofborg say this rebuilds >= 11 packages on Darwin?

Uh looks like the dep is pulled in for `polkit` on Darwin. Probably want to make that optional.

My fault in commit 1ca49b80cb97daa053fb48d6751a5cb591a09f75 / PR #72057.
