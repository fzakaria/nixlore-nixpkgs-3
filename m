From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Mobile updates
Date: Wed, 28 Nov 2018 21:32:20 +0000
Message-ID: <50596.c442612359@nixpkgs.nixlore.dev>
In-Reply-To: <50596@nixpkgs.nixlore.dev>
References: <50596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50596#issuecomment-442612359
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 I just created a new branch (forked from the current Nixpkgs) in which I implemented the separation (https://github.com/svanderburg/nixpkgs/commit/13d6088be845c82802bb70f6f7514805dff15901). Your testcase seems to pass.

What I basically did: I moved androidPkgs from androidenv to the top-level expression and moved all androidPkgs stuff to `pkgs/development/androidndk-pkgs`. 

Next thing is trying to rebase my SDK changes on top of this change and fixing to make it work with the Android NDK 18b.
