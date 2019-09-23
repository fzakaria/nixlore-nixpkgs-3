From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.emacs: fx: do not set EDITOR = [ ]
Date: Mon, 23 Sep 2019 22:26:59 +0000
Message-ID: <69318.c534309240@nixpkgs.nixlore.dev>
In-Reply-To: <69318@nixpkgs.nixlore.dev>
References: <69318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69318#issuecomment-534309240
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And maybe in you fix of the bug in 64b4a24, maybe the program was crashing because variable was expected to be present. But in reality Nix instructions was such that in the `else` case variable was not initialized, so there was no variable when program started.

And by `mkIf` in the code, now in the `else` case Nix initializes the variable by giving it the empty value.
And then, when the program starts there is a variable that it unconditionally expects.
Can that be the case?
