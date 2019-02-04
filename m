From: "clhodapp" <clhodapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchGit` requires `git` as runtime dependency
Date: Mon, 04 Feb 2019 04:12:49 +0000
Message-ID: <46603.c460126236@nixpkgs.nixlore.dev>
In-Reply-To: <46603@nixpkgs.nixlore.dev>
References: <46603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46603#issuecomment-460126236
X-GitHub-Login: clhodapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is intentional. git is not a hard dependency since it's only needed if you use fetchGit. Since Git is a sizeable dependency, we don't want to pull it in unconditionally. (Likewise for Mercurial).

This line of argument seems to throw the entire purpose and practicality of nix into question... Personally, I don't buy it, though. In my opinion, if `nix` doesn't want to support a pure dependency on `git` out of the box, it seems like `fetchGit` support should correspondingly be configured out by default.

Edit: To be clear, I'm sure you know that. I'm just trying to push back with a bit of idealism because there definitely is a way forward that is not a total compromise, it's "just" more work.
