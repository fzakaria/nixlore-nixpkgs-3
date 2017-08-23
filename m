From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QtPass not prompting for gpg password
Date: Wed, 23 Aug 2017 09:54:28 +0000
Message-ID: <28335.c324280799@nixpkgs.nixlore.dev>
In-Reply-To: <28335@nixpkgs.nixlore.dev>
References: <28335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28335#issuecomment-324280799
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is an example of how to use git bisect: http://webchick.net/node/99

Basically, you can checkout nixpkgs. Your current nixpkgs revision is `bad`, while your previous one (before you have updated the channel) is `good`. Then you can do a binary search to find the first commit that introduced the break (git bisect will guide you through the process).

On every bisect stop, you should check whether qtpass works or not and mark it with either `git bisect good` or `git bisect bad`.

You can verify the package in a next way: execute `nix-build -A qtpass` to build the qtpass, then run `./results/bin/qtpass` and check if the bug is present.
