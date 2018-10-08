From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The state of Emacs
Date: Mon, 08 Oct 2018 13:56:58 +0000
Message-ID: <11503.c427843954@nixpkgs.nixlore.dev>
In-Reply-To: <11503@nixpkgs.nixlore.dev>
References: <11503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11503#issuecomment-427843954
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if you install an emacs package from Melpa Stable, all of the dependencies of that package seem to get pulled from the latest unstable.

This should not be a problem since we switch to using Melpa by default. (Melpa Stable is too old to really be useful.)

> it would seem that if you happen to explicitly declare a direct dependency on whatever the depended-upon package is in the above situation, you actually get TWO versions of that packages on the load path, one stable and one unstable.

This is a problem we share in common with all interpreters. To mitigate the issue, I have done my best to make it difficult to declare direct dependencies, but Nix of course makes that difficult.
