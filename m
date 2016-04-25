From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Search path fixes, v2
Date: Mon, 25 Apr 2016 14:09:19 +0000
Message-ID: <14694.c214349106@nixpkgs.nixlore.dev>
In-Reply-To: <14694@nixpkgs.nixlore.dev>
References: <14694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14694#issuecomment-214349106
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hello` built successfully, so it should be okay I think. We have more things that we might want to stage simultaneously:
https://github.com/NixOS/nixpkgs/pull/14909 (simple enough)
https://github.com/NixOS/nixpkgs/pull/14907 (sounds ready, and given that my PR does little in terms of actual build changes can be the primary test subject)

EDIT: by "does little" I meant "little" in terms of what could break: I suppose that if it worked before with incorrect path to `binutils` it wouldn't be worse now or would fail with distinguishable error messages.

EDIT2: Simples! It hasn't been broken because `.dev` has a symlink for `/bin`.
