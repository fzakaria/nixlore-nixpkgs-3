From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't enable gitlab module
Date: Thu, 22 Oct 2015 12:54:04 +0000
Message-ID: <10476.c150210898@nixpkgs.nixlore.dev>
In-Reply-To: <10476@nixpkgs.nixlore.dev>
References: <10476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10476#issuecomment-150210898
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That commit alone wasn't enough to fix all the issues with gitlab (therubyracer (a gem) failed to compile, leading to gitlab being uninstallable). I ended up [updating gitlab to 8.0.5](https://github.com/NixOS/nixpkgs/compare/master...roblabla:feature-updateGitlab8.0.5), which replaced therubyracer with nodejs. That PR contains the changes I made.
